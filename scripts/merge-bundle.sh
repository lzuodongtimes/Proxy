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
set -e

DEST="$1"; shift
BDIR="$1"; shift

[ -n "$DEST" ] && [ -n "$BDIR" ] || { echo "merge-bundle.sh: 缺少 DEST/BDIR 参数" >&2; exit 1; }

mkdir -p "$DEST"
echo "合并 $# 个包到整合包根目录"

miss=""
for d in "$@"; do
  src=$(ls -d "$BDIR"/"$d"/ipkg-*/"$d" 2>/dev/null | head -1)
  if [ -z "$src" ] || [ ! -d "$src" ]; then
    echo "  - $d 没有编译产物，跳过" >&2
    miss="$miss $d"
    continue
  fi
  n=$(find "$src" -type f | wc -l)
  echo "  + $d ($n 个文件)"
  cp -fpR "$src"/. "$DEST"/
  # 某些包装到 rootfs-overlay/ 子目录，摊平到包根
  if [ -d "$DEST/rootfs-overlay" ]; then
    cp -fpR "$DEST"/rootfs-overlay/. "$DEST"/
    rm -rf "$DEST/rootfs-overlay"
  fi
done

rm -rf "$DEST/CONTROL" "$DEST/lib/apk/packages"
if [ -n "$miss" ]; then
  echo "bundle: 缺以下包，本 apk 不含它们:$miss" >&2
fi
echo "合并完成，包根文件数：$(find "$DEST" -type f | wc -l)"
