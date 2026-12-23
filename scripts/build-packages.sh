#!/bin/bash
# 只编五个面板及其依赖，并在同一步里产出五个整合包。
#
# 已踩过的坑（都写在这里，别再踩）：
#  1) 在整机 206 包的 .config 上跑 make package/compile，3 小时也编不完，面板轮不上——改成逐个面板编。
#  2) passwall / passwall2 / ssr-plus 默认开 Shadowsocks Rust 客户端+服务端，会拉整条 Rust 主机工具链
#     （实测报错 package/feeds/packages/rust [host] failed to build）——全部显式关掉。
#  3) 整合包元包的 Makefile 只写 include 模板时，构建系统的扫描器认不出它（它只 grep Makefile 文本里的
#     “call BuildPackage”），会报 No rule to make target——所以把模板内容直接内联进生成的 Makefile。
#  4) 新增 package 目录后必须删掉 tmp/.packageinfo 强制重扫，否则新符号不会进 .config。
#  5) openclash 不用 luci.mk，它没有独立的 luci-i18n-openclash-zh-cn 包，翻译内置在面板包里。
#  6) 合并文件必须拷 $(BUILD_DIR)/<包>/ipkg-*/<包>/ 这一层（IDIR 布局，坑 #6），拷 ipkg-*/ 会嵌套包名目录。
#  7) 第一个面板要现编 Go 主机工具链+全部核心，超时放宽到 5400s；仍可能被切，
#     所以失败面板重试一次 + 整合包阶段自动补编缺失核心，保证整合包不缺料。
#  8) #27 实测：不带 V=s 时 include/verbose.mk 的 SILENT 会把子 make 的全部输出丢进 /dev/null，
#     整合包失败只剩一句 ERROR 看不到原因——整合包改用 V=s -j1 编，失败时再 tail 日志。
#  9) #27 整合包失败的另一根因：合并进来的二进制需要的共享库（libubox/libuci/libnftnl…）不在
#     SYS_DEPS 直列里，CheckDependencies 判缺库。现在把被合并包自己的 Depends 并集进 BUNDLE_DEPENDS。
# 10) kmod 的 apk 落在 bin/targets/<board>/<subtarget>/packages/，不在 bin/packages——检查与收集都要看那里。
# 11) 二进制包名≠源码目录名：simple-obfs 的包是 simple-obfs-client/server；默认开启的可选后端
#     （haproxy/smartdns/ipt2socks）也要并进整合包，否则面板对应功能缺二进制。
# 13) 二进制包名坑之二（12-17 实测）：shadowsocksr-libev 只是源码目录名，真实二进制包是
#     shadowsocksr-libev-ssr-{check,local,nat,redir,server}；sing-box 的 full 变体默认开 Naive
#     出站（with_naive_outbound），二进制 NEEDED libcronet.so（immortalwrt/packages 的
#     libs/libcronet 提供），把 libcronet 一并并进整合包——包内自带 lib*.so* 自动进 .provides，
#     CheckDependencies 不再判缺库，设备上 sing-box 也能直接跑。
# 14) 别把条件依赖（+CONFIG:包名）剥成无条件依赖！曾把 +INCLUDE_NaiveProxy:naiveproxy、
#     +INCLUDE_Shadowsocks_Rust_*:... 误并进 BUNDLE_DEPENDS，passwall 去编 Chromium
#     （naiveproxy 4930 targets）、ssr-plus 去编 rustc+LLVM（3898 targets），双双撞 3000s 超时。
#     条件依赖一律丢弃；真需要的库/二进制直接写进 BUNDLE_PKGS 一起合并。
set -uo pipefail

cd /tmp/pw || exit 1
OUT=/tmp/out/proxy-apks
DIAG=$OUT/diag
mkdir -p "$OUT/bundle" "$OUT/apk" "$DIAG"

# 12) 整合包合并脚本放到构建树顶层（$(TOPDIR)），供元包 install 配方调用。
# 合并逻辑必须在独立脚本里：元包 install 配方经 BuildPackage 的 $(eval) 展开两次，
# 配方内写 $$d 这类 shell 变量会被 make 二次吃掉（$$src -> "rc"），实测六个包全挂。
# 脚本是独立文件，内部 shell 变量不受 make 展开影响；配方只传单 $ 的 make 变量。
# merge-bundle.sh 的调用约定是 <IDIR> <BUILD_DIR> <包名...>（见脚本头部），由模板决定。
[ -f "$GITHUB_WORKSPACE/scripts/merge-bundle.sh" ] || { echo "::error::找不到 scripts/merge-bundle.sh"; exit 1; }
cp "$GITHUB_WORKSPACE/scripts/merge-bundle.sh" /tmp/pw/merge-bundle.sh
chmod +x /tmp/pw/merge-bundle.sh

PANEL_DIRS="luci-app-passwall luci-app-passwall2 luci-app-openclash luci-app-nikki luci-app-homeproxy"
I18N="luci-i18n-passwall-zh-cn luci-i18n-passwall2-zh-cn luci-i18n-nikki-zh-cn luci-i18n-homeproxy-zh-cn"
CORES="xray-core sing-box mihomo nikki"
KMODS="${KMODS_OVERRIDE:-kmod-tun kmod-nft-tproxy kmod-nft-socket kmod-inet-diag kmod-netlink-diag kmod-dummy}"
# 单文件安装策略：bundle 不再把 kmod-* 写成会让 apk 去在线源求解的硬依赖（派生内核没有
# 匹配的 kmod 源，设备上直接报 kmod-xxx (no such package)），而是把匹配本线内核的 .ko
# 内嵌进包内私有目录 /usr/lib/proxy-kmod，postinst 按运行内核释放到 /lib/modules 并 depmod。
# KMOD_DROP：该线固件自带/用别的模块替代、不应内嵌也不应声明的 kmod（G100S 用 npu-tun 替代 tun）。
KMOD_DROP="${KMOD_DROP:-}"
KMOD_EXTRA="${KMOD_EXTRA:-}"
BUNDLES="passwall passwall2 openclash nikki homeproxy"
declare -A BPK KEMBED

# 从 tmp/.packageinfo 递归求 kmod 依赖闭包（只展开 kmod-*；kernel 与用户态包不递归）。
# 用法：kmod_closure "kmod-a kmod-b" -> 去重排序后的 kmod 名单。
kmod_closure() {
  local frontier="$1" seen="" k line d nf
  while [ -n "$frontier" ]; do
    nf=""
    for k in $frontier; do
      case " $seen " in *" $k "*) continue ;; esac
      seen="$seen $k"
      line=$(awk -v p="$k" '$1=="Package:"{hit=($2==p)} hit&&$1=="Depends:"{sub(/^Depends: /,"");print;exit}' tmp/.packageinfo 2>/dev/null)
      for d in $(printf '%s' "$line" | tr ',' '\n' | grep -oE 'kmod-[a-z0-9][a-z0-9-]*' | sort -u); do
        case " $seen $nf " in *" $d "*) ;; *) nf="$nf $d" ;; esac
      done
    done
    frontier="$nf"
  done
  printf '%s\n' "$seen" | tr ' ' '\n' | grep -E '^kmod-' | sort -u | tr '\n' ' '
}

# 包名别名：mihomo 由 nikki feed 的 mihomo-meta 提供（PROVIDES:=mihomo），
# 编译/查找/校验时按别名兜底，避免 defconfig 选不中、合并找不到产物目录。
alias_pkg() {
  case "$1" in
    mihomo) echo mihomo-meta ;;
    *) echo "$1" ;;
  esac
}

run_make() {
  local label="$1" tmo="$2" log="$3"; shift 3
  local start pid rc
  start=$(date +%s)
  timeout "$tmo" make -j"$(nproc)" "$@" > "$log" 2>&1 < /dev/null &
  pid=$!
  while kill -0 "$pid" 2>/dev/null; do
    sleep 30
    kill -0 "$pid" 2>/dev/null || break
    echo "    [$label] $(( $(date +%s) - start ))s｜$(wc -l < "$log" 2>/dev/null || echo 0) 行｜$(tail -1 "$log" 2>/dev/null | cut -c1-100)"
  done
  wait "$pid"; rc=$?
  echo "  => $label rc=$rc，用时 $(( $(date +%s) - start ))s"
  if [ "$rc" -ne 0 ]; then
    echo "     失败尾部："
    grep -nE "ERROR:|Error [0-9]|failed to build|missing dependencies" "$log" | tail -5 | sed 's/^/       /'
    tail -25 "$log" | sed 's/^/       /'
  fi
  return $rc
}

find_tgt() {
  local c mf dir
  for c in "package/$1" package/feeds/*/"$1"; do [ -d "$c" ] && { echo "$c"; return 0; }; done
  # 二进制包名≠源码目录名时（如 shadowsocksr-libev-ssr-redir 来自 shadowsocksr-libev/，
  # 没有以它命名的目录），从 tmp/.packageinfo 的 Source-Makefile 反查源码目录兜底（坑 #13）。
  # scan.mk 先 echo Source-Makefile 再输出该 Makefile 的 Package/Depends，
  # 所以必须记住最近的 Source-Makefile，命中目标 Package 时打印它。
  # 旧写法（先置 f 再等下一个 Source-Makefile）会取到下一个包的 Makefile，导致编错目标。
  mf=$(awk -v p="$1" '$1=="Source-Makefile:"{sm=$2} $1=="Package:"&&$2==p{print sm;exit}' tmp/.packageinfo 2>/dev/null)
  dir=${mf%/Makefile}
  if [ -n "$mf" ] && [ -d "$dir" ]; then
    case "$dir" in package/*) echo "$dir";; *) echo "package/$dir";; esac
    return 0
  fi
  return 1
}

# ---------- 1. 生成五个整合包元包（内联模板，确保扫描器认得） ----------
echo "=== 生成五个整合包元包"
TMPL="$GITHUB_WORKSPACE/scripts/bundle.Makefile.template"
[ -f "$TMPL" ] || { echo "::error::找不到 $TMPL"; exit 1; }
# 系统级依赖：an758x/ZWRT 用全家桶；RTL9617C / G100S 线经 SYS_DEPS_OVERRIDE 传裁剪版。
SYS_DEPS="${SYS_DEPS_OVERRIDE:-+luci-base +kmod-tun +kmod-nft-tproxy +kmod-nft-socket +kmod-inet-diag +ip-full +dnsmasq-full +curl +ca-bundle +bash +jshn +jsonfilter +cgi-io +unzip +flock +resolveip +lua +libuci-lua +luci-compat +luci-lib-jsonc +luasocket +luci-lib-nixio +coreutils +coreutils-base64 +coreutils-nohup +coreutils-timeout +usign +yq +sqlite3-cli +ucode-mod-digest +ucode-mod-math +ucode-mod-uloop +ruby +ruby-yaml}"
gen() {
  local name="$1" title="$2" pkgs="$3" d="package/proxy-bundle-$1" extra m
  BPK["$name"]="$pkgs"
  # 被合并包自己的运行时依赖并集（去掉它们自身，避免 apk 再去拉已并进包里的包）。
  # 注意：条件依赖（+CONFIG:pkg）会被下面的 grep 过滤丢弃——这是有意的（坑 #14）：
  # 剥前缀并进依赖会把 naiveproxy/shadowsocks-rust 这类编译风暴误拉进来；
  # 真需要的东西（如 libcronet）直接写进 BUNDLE_PKGS 一起合并。
  extra=$(awk -v pkgs="$pkgs" 'BEGIN{n=split(pkgs,a," ");for(i=1;i<=n;i++)want[a[i]]=1} /^Package: /{p=$2} /^Depends: /{if(want[p]){s=$0;sub(/^Depends: /,"",s);print s}}' tmp/.packageinfo 2>/dev/null | tr ' ' '\n' | grep -E '^\+?[a-zA-Z0-9][a-zA-Z0-9._-]*$' | sort -u)
  for m in $pkgs; do extra=$(printf '%s\n' "$extra" | grep -vx "+$m" | grep -vx "$m"); done
  extra=$(printf '%s\n' "$extra" | grep -v '^$' | tr '\n' ' ')
  # 把 kmod 硬依赖从在线 Depends 中拆出：派生内核的 kmod 不在设备公开源，
  # 保留成 Depends 会让单个 bundle apk add 直接失败（no such package）。
  # 这些模块改为内嵌（见第 4 步收集 + 模板 postinst 释放）。
  local kdeps udeps klist
  kdeps=$(printf '%s\n' "$extra" | tr ' ' '\n' \
          | grep -oE '^[+]?kmod-[a-z0-9][a-z0-9-]*$' | sed 's/^+//' | sort -u)
  udeps=$(printf '%s\n' "$extra" | tr ' ' '\n' \
          | grep -vE '^[+]?kmod-' | grep -v '^$' | sort -u | tr '\n' ' ')
  for d in $KMOD_DROP; do
    [ -n "$d" ] || continue
    kdeps=$(printf '%s\n' "$kdeps" | grep -vx "$d")
  done
  # 内嵌闭包：面板直接 kmod 的递归 kmod 依赖 + 本线选中编译的 KMODS + 额外项，
  # 再剔除该线明确不适用的模块（如 G100S 的 kmod-tun）。
  klist="$kdeps"
  for d in $KMODS $KMOD_EXTRA; do
    [ -n "$d" ] || continue
    case " $KMOD_DROP " in *" $d "*) continue ;; esac
    klist="$klist $d"
  done
  local allk
  allk=$( { kmod_closure "$klist"; printf '%s\n' "$klist"; } \
          | tr ' ' '\n' | grep -E '^kmod-' | sort -u)
  for d in $KMOD_DROP; do
    [ -n "$d" ] || continue
    allk=$(printf '%s\n' "$allk" | grep -vx "$d")
  done
  KEMBED["$name"]=$(printf '%s\n' "$allk" | sed '/^$/d' | tr '\n' ' ')

  mkdir -p "$d"
  {
    echo "BUNDLE_NAME:=proxy-bundle-$name"
    echo "BUNDLE_TITLE:=$title"
    # 在线 Depends 只保留用户态包（由设备自身 apk 源提供）；kmod 已改为包内释放。
    echo "BUNDLE_DEPENDS:=$udeps"
    echo "BUNDLE_PKGS:=$pkgs"
    cat "$TMPL"
  } > "$d/Makefile"
  echo "  $name：用户态依赖 $(printf '%s' "$udeps" | wc -w) 个，内嵌 kmod $(printf '%s' "${KEMBED[$name]}" | wc -w) 个"
  echo "  $name 在线依赖: $(printf '%s' "$udeps" | tr '\n' ' ')"
  echo "  $name 内嵌kmod: ${KEMBED[$name]}"
}
gen passwall  "PassWall 整合包（含核心与中文）"   "luci-app-passwall luci-i18n-passwall-zh-cn xray-core sing-box libcronet chinadns-ng dns2socks microsocks simple-obfs-client ipt2socks haproxy smartdns v2ray-plugin v2ray-geoip v2ray-geosite geoview dns2tcp tcping lyaml"
gen passwall2 "PassWall2 整合包（含核心与中文）"  "luci-app-passwall2 luci-i18n-passwall2-zh-cn xray-core sing-box libcronet chinadns-ng dns2socks microsocks simple-obfs-client ipt2socks haproxy v2ray-plugin v2ray-geoip v2ray-geosite geoview dns2tcp tcping lyaml"
gen openclash "OpenClash 整合包（含 mihomo 与中文）" "luci-app-openclash mihomo geoview"
gen nikki     "Nikki 整合包（含 mihomo 与中文）"     "luci-app-nikki luci-i18n-nikki-zh-cn nikki mihomo"
gen homeproxy "HomeProxy 整合包（含 sing-box 与中文）" "luci-app-homeproxy luci-i18n-homeproxy-zh-cn sing-box libcronet"

# 整合包要并入的全部辅助包并集：面板 Depends 未必自动拉这些（dns2tcp 等），
# 不显式写进 .config，defconfig 会保持未选中，依赖编译空跑 rc=0 但不出 apk。
AUX=""
for n in $BUNDLES; do
  for p in ${BPK[$n]}; do AUX="$AUX $p"; done
done
AUX="$(echo $AUX | tr ' ' '\n' | sort -u)"

# ---------- 2. 裁 .config ----------
echo "=== 裁剪 .config（只留五个面板的依赖闭包）"
cp .config .config.full.bak
BEFORE=$(grep -c '^CONFIG_PACKAGE_.*=y' .config.full.bak)
grep -v '^CONFIG_PACKAGE_' .config | grep -v '^# CONFIG_PACKAGE_' > .config.pruned
mv .config.pruned .config
for p in $PANEL_DIRS $I18N $CORES $KMODS $AUX; do echo "CONFIG_PACKAGE_$p=y" >> .config; done
# mihomo 别名变体兜底：基座自带真实 mihomo 时该符号无害；nikki feed 目标由它提供核心。
echo "CONFIG_PACKAGE_mihomo-meta=y" >> .config
for n in $BUNDLES; do echo "CONFIG_PACKAGE_proxy-bundle-$n=y" >> .config; done
for pfx in luci-app-passwall luci-app-passwall2; do
  for k in INCLUDE_Shadowsocks_Rust_Client INCLUDE_Shadowsocks_Rust_Server; do
    echo "# CONFIG_PACKAGE_${pfx}_${k} is not set" >> .config
  done
done

# 新增了 package/proxy-bundle-* 目录，必须删扫描缓存强制重扫，否则新符号进不了 .config
rm -f tmp/.packageinfo tmp/.config-package.in
make defconfig > /tmp/log-defconfig-prune.txt 2>&1
AFTER=$(grep -c '^CONFIG_PACKAGE_.*=y' .config)
echo "裁剪前 ${BEFORE} 个包 =y，裁剪+defconfig 后 ${AFTER} 个"
for p in $PANEL_DIRS $I18N $CORES $KMODS; do
  grep -q "^CONFIG_PACKAGE_$p=[ym]" .config || echo "  注意：$p 没进 .config"
done
for n in $BUNDLES; do
  grep -q "^CONFIG_PACKAGE_proxy-bundle-$n=[ym]" .config && echo "  ✓ proxy-bundle-$n 已进 .config" || echo "  !!! proxy-bundle-$n 没进 .config"
done
grep -q '^CONFIG_PACKAGE_shadowsocks-rust=y' .config && echo "  !!! rust 仍在 .config" || echo "  ✓ shadowsocks-rust 已不在 .config"
{ df -h / /tmp; echo; du -sh build_dir staging_dir 2>/dev/null; } > "$DIAG/df-cut.txt" 2>&1 || true

# ---------- 3. 逐个面板编译 ----------
: > /tmp/failed.txt
for p in $PANEL_DIRS; do
  tgt=$(find_tgt "$p") || { echo "SKIP $p（树里没有）"; echo "$p (not found)" >> /tmp/failed.txt; continue; }
  echo "=== 编面板 $p  ($tgt)"
  run_make "$p" 5400 "/tmp/log-$p.txt" "$tgt/compile" || echo "$p (compile failed)" >> /tmp/failed.txt
done

# ---------- 3.5 失败面板重试一次（此时依赖大多已被后面的面板编出） ----------
for p in $PANEL_DIRS; do
  grep -q "^$p (compile failed)" /tmp/failed.txt || continue
  tgt=$(find_tgt "$p") || continue
  echo "=== 重试面板 $p"
  if run_make "$p-retry" 3600 "/tmp/log-$p-retry.txt" "$tgt/compile"; then
    sed -i "/^$p (compile failed)$/d" /tmp/failed.txt
  fi
done

# ---------- 4. 整合包（先补编缺失的核心；V=s -j1 保证失败原因可见） ----------
for n in $BUNDLES; do
  echo "=== 打整合包 proxy-bundle-$n"
  for d in ${BPK[$n]}; do
    ad=$(alias_pkg "$d")
    ls -d build_dir/target-*/"$ad"/ipkg-*/"$ad" >/dev/null 2>&1 && continue
    tgt=$(find_tgt "$ad") || { echo "  (补编跳过：$d 不在树里)"; continue; }
    echo "  补编 $d"
    run_make "dep-$ad" 1800 "/tmp/log-dep-$ad.txt" "$tgt/compile" || echo "$d (dep compile failed)" >> /tmp/failed.txt
  done
  # 内嵌匹配本线内核的 .ko（实现“单个 apk 装完”的关键）。OpenWrt 打包前 IDIR 布局为
  # build_dir/.../ipkg-<arch>/kmod-<名>/lib/modules/<KV>/**.ko（与坑 #6 同一布局）。
  # 存成 .ko.dat 私有数据，避免构建系统按内核模块自动补依赖/strip；设备端 postinst 再释放。
  EMBED="kmod-embed/proxy-bundle-$n"
  rm -rf "$EMBED"; mkdir -p "$EMBED"
  find build_dir -type f -name '*.ko' -path '*ipkg*' 2>/dev/null > /tmp/all-ko.txt || true
  emb=0; missk=""
  for k in ${KEMBED[$n]}; do
    kos=$(grep -E "/$k/.*\.ko$" /tmp/all-ko.txt 2>/dev/null || true)
    if [ -n "$kos" ]; then
      for ko in $kos; do
        b=$(basename "$ko")
        if [ ! -e "$EMBED/$b.dat" ] && cp "$ko" "$EMBED/$b.dat" 2>/dev/null; then emb=$((emb+1)); fi
      done
    else
      missk="$missk $k"
    fi
  done
  echo "  [$n] 内嵌模块文件 $emb 个；未找到独立 .ko 的 kmod（若内核内置则正常）:$missk"
  { echo "panel=$n"; echo "embed_dat=$emb"; echo "missing_idir:$missk"; } > "$DIAG/kmod-embed-$n.txt" 2>/dev/null || true
  run_make "bundle-$n" 3000 "/tmp/log-bundle-$n.txt" V=s -j1 "package/proxy-bundle-$n/compile" || echo "bundle-$n (failed)" >> /tmp/failed.txt
  f=$(find bin/packages bin/targets -name "proxy-bundle-$n-*.apk" 2>/dev/null | head -1)
  if [ -n "$f" ]; then
    cp "$f" "$OUT/bundle/"; echo "  -> $(basename "$f") ($(du -h "$f" | cut -f1))"
  else
    # 防静默：make 过了但产物没找到也要报（12-17 passwall2 异常：编译显示 no-op 但无 apk）
    echo "  !! proxy-bundle-$n 没找到产物"
    echo "bundle-$n (产物未找到)" >> /tmp/failed.txt
  fi
done

echo "=== 面板/核心 apk 到位情况"
for p in $PANEL_DIRS $I18N $CORES $KMODS; do
  ap=$(alias_pkg "$p")
  if find bin/packages bin/targets -name "$ap-*.apk" 2>/dev/null | grep -q .; then echo "  OK $p"; else echo "  缺 $p"; echo "$p (missing)" >> /tmp/failed.txt; fi
done

# kmod 的 apk 在 bin/targets 下，统一收进散包目录，供需要时取（单包已内嵌，不再依赖设备在线 kmod 源）。
find bin/targets -name '*.apk' -exec cp -n {} "$OUT/apk/" \; 2>/dev/null || true

echo "=== 整合包清单"
ls -lh "$OUT/bundle" 2>/dev/null || true
echo "=== 失败清单"
cat /tmp/failed.txt 2>/dev/null || true

{ df -h / /tmp; echo; du -sh build_dir staging_dir bin dl 2>/dev/null; echo; echo "apk 总数: $(find bin/packages bin/targets -name '*.apk' | wc -l)"; } > "$DIAG/df-final.txt" 2>&1 || true
dmesg 2>/dev/null | grep -iE 'no space|ext4|out of memory|killed process' | tail -30 > "$DIAG/dmesg.txt" 2>/dev/null || true
cp /tmp/failed.txt "$DIAG/" 2>/dev/null || true
cp /tmp/failed.txt "$OUT/" 2>/dev/null || true
cp /tmp/log-*.txt "$DIAG/" 2>/dev/null || true
echo "=== 诊断已落 $DIAG"
