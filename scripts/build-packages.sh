#!/bin/bash
# 只编六个面板及其依赖，并直接产出六个整合包。
#
# 上一轮（#25）学到的事：
#  1) make -k package/compile 把整机 200+ 包全拉起来，3 小时预算烧光也没轮到面板，
#     最后被 timeout 杀掉（日志里的 “wait: No child processes”）。改为逐个面板编，
#     每个面板会自己把依赖链编完，边编边出包，不会全盘白费。
#  2) passwall / passwall2 / ssr-plus 默认打开 Shadowsocks Rust 客户端+服务端，
#     会拉整条 Rust 主机工具链（package/feeds/packages/rust [host] failed to build）。
#     本轮全部显式关掉。
#  3) 整合包目录必须在 defconfig 之前落地，否则 make 报 “No rule to make target”。
set -uo pipefail

cd /tmp/pw || exit 1
OUT=/tmp/out/proxy-apks
DIAG=$OUT/diag
mkdir -p "$OUT/bundle" "$DIAG"

PANEL_DIRS="luci-app-passwall luci-app-passwall2 luci-app-openclash luci-app-nikki luci-app-ssr-plus luci-app-homeproxy"
I18N="luci-i18n-passwall-zh-cn luci-i18n-passwall2-zh-cn luci-i18n-openclash-zh-cn luci-i18n-nikki-zh-cn luci-i18n-ssr-plus-zh-cn luci-i18n-homeproxy-zh-cn"
CORES="xray-core sing-box mihomo nikki"
KMODS="kmod-tun kmod-nft-tproxy kmod-nft-socket kmod-inet-diag kmod-dummy"
BUNDLES="passwall passwall2 openclash nikki ssr-plus homeproxy"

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
    grep -nE "ERROR:|Error [0-9]|failed to build" "$log" | tail -5 | sed 's/^/       /'
  fi
  return $rc
}

# ---------- 1. 整合包元包先落地 ----------
echo "=== 生成六个整合包元包"
cp "$GITHUB_WORKSPACE/scripts/bundle.Makefile.template" scripts/ || { echo "::warning::没有模板"; }
SYS_DEPS="+luci-base +kmod-tun +kmod-nft-tproxy +kmod-nft-socket +kmod-inet-diag +ip-full +dnsmasq-full +curl +ca-bundle +bash +jshn +jsonfilter +cgi-io +unzip +flock +resolveip +lua +libuci-lua +luci-compat +luci-lib-jsonc +luasocket +luci-lib-nixio +coreutils +coreutils-base64 +coreutils-nohup +coreutils-timeout +usign +yq +sqlite3-cli +ucode-mod-digest +ucode-mod-math +ucode-mod-uloop +ruby +ruby-yaml"
gen() {
  local name="$1" title="$2" pkgs="$3" d="package/proxy-bundle-$1"
  mkdir -p "$d"
  {
    echo "BUNDLE_NAME:=proxy-bundle-$name"
    echo "BUNDLE_TITLE:=$title"
    echo "BUNDLE_DEPENDS:=$SYS_DEPS"
    echo "BUNDLE_PKGS:=$pkgs"
    echo 'include $(TOPDIR)/scripts/bundle.Makefile.template'
  } > "$d/Makefile"
}
gen passwall  "PassWall 整合包（含核心与中文）"   "luci-app-passwall luci-i18n-passwall-zh-cn xray-core sing-box chinadns-ng dns2socks microsocks simple-obfs v2ray-plugin v2ray-geoip v2ray-geosite geoview dns2tcp tcping lyaml"
gen passwall2 "PassWall2 整合包（含核心与中文）"  "luci-app-passwall2 luci-i18n-passwall2-zh-cn xray-core sing-box chinadns-ng dns2socks microsocks shadowsocks-rust-simple-obfs v2ray-plugin v2ray-geoip v2ray-geosite geoview dns2tcp tcping lyaml"
gen openclash "OpenClash 整合包（含 mihomo 与中文）" "luci-app-openclash luci-i18n-openclash-zh-cn mihomo geoview"
gen nikki     "Nikki 整合包（含 mihomo 与中文）"     "luci-app-nikki luci-i18n-nikki-zh-cn nikki mihomo"
gen ssr-plus  "SSR Plus+ 整合包（含核心与中文）"     "luci-app-ssr-plus luci-i18n-ssr-plus-zh-cn xray-core shadowsocksr-libev chinadns-ng dns2socks microsocks v2ray-geoip v2ray-geosite geoview dns2tcp tcping lyaml"
gen homeproxy "HomeProxy 整合包（含 sing-box 与中文）" "luci-app-homeproxy luci-i18n-homeproxy-zh-cn sing-box"

# ---------- 2. 裁 .config ----------
echo "=== 裁剪 .config（只留六个面板的依赖闭包）"
cp .config .config.full.bak
BEFORE=$(grep -c '^CONFIG_PACKAGE_.*=y' .config.full.bak)
grep -v '^CONFIG_PACKAGE_' .config | grep -v '^# CONFIG_PACKAGE_' > .config.pruned
mv .config.pruned .config
for p in $PANEL_DIRS $I18N $CORES $KMODS; do echo "CONFIG_PACKAGE_$p=y" >> .config; done
for n in $BUNDLES; do echo "CONFIG_PACKAGE_proxy-bundle-$n=y" >> .config; done
# Rust 客户端/服务端：会拉整条 Rust 主机工具链，2 核上编不出来（#25 实际报错）
for pfx in luci-app-passwall luci-app-passwall2 luci-app-ssr-plus; do
  for k in INCLUDE_Shadowsocks_Rust_Client INCLUDE_Shadowsocks_Rust_Server; do
    echo "# CONFIG_PACKAGE_${pfx}_${k} is not set" >> .config
  done
done

make defconfig > /tmp/log-defconfig-prune.txt 2>&1
AFTER=$(grep -c '^CONFIG_PACKAGE_.*=y' .config)
echo "裁剪前 ${BEFORE} 个包 =y，裁剪+defconfig 后 ${AFTER} 个"
for t in "面板" "中文" "核心" "kmod" "整合包"; do :; done
for p in $PANEL_DIRS $I18N $CORES $KMODS; do
  grep -q "^CONFIG_PACKAGE_$p=[ym]" .config || echo "  注意：$p 没进 .config"
done
for n in $BUNDLES; do
  grep -q "^CONFIG_PACKAGE_proxy-bundle-$n=[ym]" .config || echo "  注意：proxy-bundle-$n 没进 .config"
done
if grep -q '^CONFIG_PACKAGE_shadowsocks-rust=y' .config; then echo "  !!! rust 仍在 .config 里"; else echo "  ✓ shadowsocks-rust 已不在 .config"; fi
if grep -q '^CONFIG_PACKAGE_luci-app-passwall_INCLUDE_Shadowsocks_Rust_Server=y' .config; then echo "  !!! passwall rust server 仍开启"; else echo "  ✓ passwall rust 已关"; fi
{ df -h / /tmp; echo; du -sh build_dir staging_dir 2>/dev/null; } > "$DIAG/df-cut.txt" 2>&1 || true

# ---------- 3. 逐个面板编译（每个会自己把依赖链编完） ----------
: > /tmp/failed.txt
for p in $PANEL_DIRS; do
  tgt=""
  for c in "package/$p" package/feeds/*/"$p"; do [ -d "$c" ] && { tgt="$c"; break; }; done
  if [ -z "$tgt" ]; then echo "SKIP $p（树里没有）"; echo "$p (not found)" >> /tmp/failed.txt; continue; fi
  echo "=== 编面板 $p  ($tgt)"
  run_make "$p" 4500 "/tmp/log-$p.txt" "$tgt/compile" || echo "$p (compile failed)" >> /tmp/failed.txt
done

# ---------- 4. 整合包 ----------
for n in $BUNDLES; do
  echo "=== 打整合包 proxy-bundle-$n"
  run_make "bundle-$n" 1500 "/tmp/log-bundle-$n.txt" "package/proxy-bundle-$n/compile" || echo "bundle-$n (failed)" >> /tmp/failed.txt
  f=$(find bin/packages -name "proxy-bundle-$n-*.apk" 2>/dev/null | head -1)
  if [ -n "$f" ]; then cp "$f" "$OUT/bundle/"; echo "  -> $(basename "$f") ($(du -h "$f" | cut -f1))"; fi
done

echo "=== 面板/核心 apk 到位情况"
for p in $PANEL_DIRS $I18N $CORES $KMODS; do
  if find bin/packages -name "$p-*.apk" 2>/dev/null | grep -q .; then echo "  OK $p"; else echo "  缺 $p"; echo "$p (missing)" >> /tmp/failed.txt; fi
done

echo "=== 整合包清单"
ls -lh "$OUT/bundle" 2>/dev/null || true
echo "=== 失败清单"
cat /tmp/failed.txt 2>/dev/null || true

{ df -h / /tmp; echo; du -sh build_dir staging_dir bin dl 2>/dev/null; echo; echo "apk 总数: $(find bin/packages -name '*.apk' | wc -l)"; } > "$DIAG/df-final.txt" 2>&1 || true
dmesg 2>/dev/null | grep -iE 'no space|ext4|out of memory|killed process' | tail -30 > "$DIAG/dmesg.txt" 2>/dev/null || true
cp /tmp/failed.txt "$DIAG/" 2>/dev/null || true
cp /tmp/log-*.txt "$DIAG/" 2>/dev/null || true
echo "=== 诊断已落 $DIAG"
