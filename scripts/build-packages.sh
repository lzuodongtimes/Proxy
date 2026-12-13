#!/bin/bash
# 只编我们要的东西，不再去编整个固件。
#
# 关键事实：ponwrt 的 configs/an7581.config 里有 206 个 =y + 63 个 =m 的包（windows 固件、linux-firmware、
# elfutils、ncurses 全在里面）。在这份 .config 上跑任何 make 编译目标，都会把这一整套拉起来，
# 2 核 runner 上根本编不完。所以先把 CONFIG_PACKAGE_* 的选择全部清掉，只留目标/内核设置，
# 再显式打开六个面板 + 核心 + 必要的 kmod，让 defconfig 自动补齐依赖，然后一次性编这份小集合。
set -uo pipefail

cd /tmp/pw || exit 1
DIAG=/tmp/out/proxy-apks/diag
mkdir -p "$DIAG"

PANELS="luci-app-passwall luci-i18n-passwall-zh-cn luci-app-passwall2 luci-i18n-passwall2-zh-cn luci-app-openclash luci-i18n-openclash-zh-cn luci-app-nikki luci-i18n-nikki-zh-cn luci-app-ssr-plus luci-i18n-ssr-plus-zh-cn luci-app-homeproxy luci-i18n-homeproxy-zh-cn nikki mihomo sing-box xray-core"
KMODS="kmod-tun kmod-nft-tproxy kmod-nft-socket kmod-inet-diag kmod-dummy"

echo "=== 裁剪 .config ==="
cp .config .config.full.bak
BEFORE=$(grep -c '^CONFIG_PACKAGE_.*=y' .config.full.bak)
grep -v '^CONFIG_PACKAGE_' .config | grep -v '^# CONFIG_PACKAGE_' > .config.pruned
mv .config.pruned .config
for p in $PANELS $KMODS; do echo "CONFIG_PACKAGE_$p=y" >> .config; done
# 不全局开中文翻译：那会把 feed 里上百个 luci-i18n-*-zh-cn 全部默认选上。
# 只开我们六个面板自己的中文包（上面已显式写）。
# shadowsocks-rust 要拉整条 Rust 主机工具链，在 2 核上注定超时，本轮先不开（核心走 xray/sing-box）。
echo "# CONFIG_PACKAGE_luci-app-passwall2_INCLUDE_Shadowsocks_Rust_Client is not set" >> .config

make defconfig > /tmp/log-defconfig-prune.txt 2>&1
AFTER=$(grep -c '^CONFIG_PACKAGE_.*=y' .config)
echo "裁剪前 ${BEFORE} 个包 =y，裁剪+defconfig 后 ${AFTER} 个"
echo "--- 六个面板与中文包："
grep -E "^CONFIG_PACKAGE_(luci-app-(passwall2?|openclash|nikki|ssr-plus|homeproxy)|luci-i18n-(passwall2?|openclash|nikki|ssr-plus|homeproxy)-zh-cn)=(y|m)" .config || echo "  MISSING!"
echo "--- 核心："
grep -E "^CONFIG_PACKAGE_(xray-core|sing-box|mihomo|nikki)=(y|m)" .config || echo "  MISSING!"
echo "--- kmod："
grep -E "^CONFIG_PACKAGE_kmod-(tun|nft-tproxy|nft-socket|inet-diag|dummy)=(y|m)" .config || true
echo "--- 大件是否还在：（linux-firmware / elfutils / qt / rust 应该都没了）"
grep -E "^CONFIG_PACKAGE_(linux-firmware|elfutils|qt5base|rust|python3-light)=" .config || echo "  无"

{ df -h / /tmp; echo; du -sh build_dir staging_dir 2>/dev/null; } > "$DIAG/df-cut.txt" 2>&1 || true

BUILD_TIMEOUT="${BUILD_TIMEOUT:-10800}"
echo "=== 开始 make -k package/compile（超时 ${BUILD_TIMEOUT}s，nproc=$(nproc)）"
start=$(date +%s)
timeout "$BUILD_TIMEOUT" make -k -j"$(nproc)" package/compile > /tmp/log-packages.txt 2>&1 < /dev/null &
pid=$!
while kill -0 "$pid" 2>/dev/null; do
  sleep 30
  kill -0 "$pid" 2>/dev/null || break
  echo "    [package/compile] 已跑 $(( $(date +%s) - start ))s｜日志 $(wc -l < /tmp/log-packages.txt 2>/dev/null || echo 0) 行｜$(tail -1 /tmp/log-packages.txt 2>/dev/null | cut -c1-100)"
done
wait "$pid"; rc=$?
echo "=== package/compile 结束 rc=$rc，用时 $(( $(date +%s) - start ))s"
if [ "$rc" -ne 0 ]; then
  echo "--- 日志最后的失败点（-k 模式，其他包会继续编）---"
  grep -nE "^make.*Error|ERROR:|failed to build|No space left" /tmp/log-packages.txt | tail -20
  tail -20 /tmp/log-packages.txt
fi
{
  df -h / /tmp
  echo
  du -sh build_dir staging_dir bin dl 2>/dev/null
  echo
  echo "--- 已产出的 apk 数：$(find bin/packages -name '*.apk' 2>/dev/null | wc -l)"
} > "$DIAG/df-after-build.txt" 2>&1 || true

: > /tmp/failed.txt
for p in $PANELS $KMODS; do
  if find bin/packages -name "$p-*.apk" 2>/dev/null | grep -q .; then
    echo "  OK $p"
  else
    echo "  缺 $p（下面单独补编）"
    echo "$p  (missing after bulk build)" >> /tmp/failed.txt
  fi
done

# 补编：大编里没出来的包单独再试一次（此时绝大多数依赖已编好，很快）
while read -r p _rest; do
  [ -n "$p" ] || continue
  tgt=""
  for c in "package/$p" package/feeds/*/"$p"; do
    if [ -d "$c" ]; then tgt="$c"; break; fi
  done
  if [ -z "$tgt" ]; then echo "  SKIP $p（树里没有）"; continue; fi
  echo "=== 补编 $p ($tgt)"
  if timeout 1200 make -j"$(nproc)" "$tgt/compile" > "/tmp/log-retry-$p.txt" 2>&1 < /dev/null; then
    find bin/packages -name "$p-*.apk" 2>/dev/null | head -1 | sed 's/^/    -> /'
  else
    echo "    失败，尾部："; tail -15 "/tmp/log-retry-$p.txt" | sed 's/^/      /'
  fi
done < /tmp/failed.txt

echo "=== 失败/缺失清单 ==="
cat /tmp/failed.txt || true

{ df -h / /tmp; echo; du -sh build_dir staging_dir bin dl 2>/dev/null; } > "$DIAG/df-final.txt" 2>&1 || true
dmesg 2>/dev/null | grep -iE 'no space|ext4|blocked out of memory|killed process' | tail -50 > "$DIAG/dmesg.txt" 2>/dev/null || true
cp /tmp/failed.txt "$DIAG/" 2>/dev/null || true
cp /tmp/log-*.txt "$DIAG/" 2>/dev/null || true
echo "=== 诊断已落 $DIAG"
ls -lh "$DIAG" 2>/dev/null | head -20 || true
