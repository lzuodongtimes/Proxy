#!/bin/sh
# 整合包合并脚本：把若干已编译包的文件并进单个 apk 根目录。
#
# 为什么要独立成脚本：元包的 install 配方经 $(eval $(call BuildPackage,...))
# 会经历两次 make 展开，配方里写 $$d 这类 shell 变量第一次展开变成 $d，
# 第二次被 make 当成 make 变量吃掉（$$src -> $src -> $s(空)+rc -> "rc"），
# 实测 6 个整合包全挂在 cp: cannot stat 'rc/.'。
# 把 shell 循环搬进独立脚本后，配方里只剩 make 变量（均在配方级只展开一次，
# 稳定可靠），shell 变量全在本脚本内，不受 make 展开次数影响。
#
# 用法: merge-bundle.sh <目标目录 $(1)> <BUILD_DIR> <包名1 包名2 ...>
# （调用约定由 scripts/bundle.Makefile.template 决定，别改成别的签名！）
set -e

DEST="$1"; shift
BDIR="$1"; shift

[ -n "$DEST" ] && [ -n "$BDIR" ] || { echo "merge-bundle.sh: 缺少 DEST/BDIR 参数" >&2; exit 1; }

mkdir -p "$DEST"
echo "合并 $# 个包到整合包根目录"

# 找包的编译产物目录（IDIR 布局）。
# 已踩坑：只按 $(BUILD_DIR)/<包>/ipkg-*/<包> 找会大面积扑空——
# 普通包的构建目录带版本号（如 xray-core-25.9.11/），而新版打包系统的
# IDIR 又在 .pkgdir/<包名> 下，实测 xray-core/sing-box/mihomo 和一票小工具
# 全是"没有编译产物，跳过"，整合包只剩面板本体、缺全部核心。
# 所以这里逐级兜底查找（老布局 -> 版本化目录/新布局），并在日志里打印
# 实际来源，方便下次排查。
find_idir() {
  _d="$1"
  for _c in "$_d" $( [ "$_d" = "mihomo" ] && echo mihomo-meta ); do
    _src=$(ls -d "$BDIR"/"$_c"/ipkg-*/"$_c" 2>/dev/null | head -1)
    if [ -n "$_src" ] && [ -d "$_src" ]; then echo "$_src"; return 0; fi
    _src=$(find "$BDIR" -maxdepth 4 -type d \( -path "*/ipkg-*/$_c" -o -path "*/.pkgdir/$_c" \) 2>/dev/null | head -1)
    if [ -n "$_src" ]; then echo "$_src"; return 0; fi
  done
  return 0
}

miss=""
for d in "$@"; do
  src=$(find_idir "$d")
  if [ -z "$src" ] || [ ! -d "$src" ]; then
    # LuCI 的 i18n 子包有时由 luci.mk 在线生成，build_dir 里的目录名不稳定；
    # 直接从编译树里按 passwall2.zh-cn.lmo 这种文件名兜底捞回来。
    case "$d" in
      luci-i18n-*-zh-cn)
        app=${d#luci-i18n-}
        app=${app%-zh-cn}
        # DEST 在 build_dir 树内，find 必须排除整合包自己刚拷进去的 lmo，否则会把
        # 已在 DEST 的文件再 cp 到自身（cp: are the same file）导致打包配方 Error 1。
        lmo=$(find "$BDIR" -type f -name "$app.zh-cn.lmo" ! -path "$DEST/*" 2>/dev/null | head -1)
        if [ -n "$lmo" ]; then
          mkdir -p "$DEST/usr/lib/lua/luci/i18n"
          [ "$lmo" != "$DEST/usr/lib/lua/luci/i18n/$app.zh-cn.lmo" ] && cp -fp "$lmo" "$DEST/usr/lib/lua/luci/i18n/"
          echo "  + $d（从编译树直接补入 $app.zh-cn.lmo）"
          continue
        fi
        ;;
    esac
    echo "  - $d 没有编译产物，跳过" >&2
    miss="$miss $d"
    continue
  fi
  case "$src" in
    "$DEST"|"$DEST"/*) echo "  = $d 源与目标重叠，跳过"; continue ;;
  esac
  n=$(find "$src" -type f | wc -l)
  echo "  + $d ($n 个文件 ← ${src#"$BDIR"/})"
  # -n 不覆盖已存在文件：面板自带 lmo 与 i18n 子包同名时不再触发 same-file 报错
  cp -fnR "$src"/. "$DEST"/ 2>/dev/null || cp -fpR "$src"/. "$DEST"/
  # 即使包目录匹配，也兜底确认 .lmo 真的并进来了
  case "$d" in
    luci-i18n-*-zh-cn)
      app=${d#luci-i18n-}
      app=${app%-zh-cn}
      if [ ! -f "$DEST/usr/lib/lua/luci/i18n/$app.zh-cn.lmo" ]; then
        lmo=$(find "$BDIR" -type f -name "$app.zh-cn.lmo" ! -path "$DEST/*" 2>/dev/null | head -1)
        if [ -n "$lmo" ]; then
          mkdir -p "$DEST/usr/lib/lua/luci/i18n"
          cp -fp "$lmo" "$DEST/usr/lib/lua/luci/i18n/"
          echo "  + 补入 $app.zh-cn.lmo"
        fi
      fi
      ;;
  esac
  # 某些包装到 rootfs-overlay/ 子目录，摊平到包根
  if [ -d "$DEST/rootfs-overlay" ]; then
    cp -fpR "$DEST"/rootfs-overlay/. "$DEST"/
    rm -rf "$DEST/rootfs-overlay"
  fi
done

rm -rf "$DEST/CONTROL" "$DEST/lib/apk/packages"
if [ -n "$miss" ]; then
  echo "bundle: 缺以下包，本 apk 不含它们:$miss" >&2
  # 同步写进构建脚本的失败清单（/tmp/failed.txt），release 说明的"没编过的包"能看到缺料。
  # basename $DEST 自带 proxy-bundle- 前缀，别再拼一个（曾出现 proxy-bundle-proxy-bundle- 双前缀）；
  # install 配方展开两次、脚本会跑两遍，先查重再写，避免重复行。
  if [ -f /tmp/failed.txt ]; then
    _line="$(basename "$DEST") 缺料:$miss"
    grep -qxF "$_line" /tmp/failed.txt 2>/dev/null || echo "$_line" >> /tmp/failed.txt
  fi
fi
echo "合并完成，包根文件数：$(find "$DEST" -type f | wc -l)"
