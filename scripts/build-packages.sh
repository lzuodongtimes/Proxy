#!/bin/bash
# 逐个编译六个面板 + 依赖，并为每个包落盘真实编译日志。
# 关键：每个 make 都带超时，并在等待期间每 25 秒打印一次心跳（已跑秒数 / 日志行数 / 日志最后一行）。
# 上一轮就是卡在这里：一个包的 make 把输出重定向进文件后，CI 页面就永远停在那一行，
# 没人能分辨它是在慢慢编、还是卡死了。心跳 + 超时能让这件事一眼可读。
set -uo pipefail

cd /tmp/pw || exit 1
DIAG=/tmp/out/proxy-apks/diag
mkdir -p "$DIAG"

PKG_TIMEOUT="${PKG_TIMEOUT:-1800}"

echo "=== 打包段前磁盘占用 ==="
df -h / /tmp
echo "nproc=$(nproc)  PKG_TIMEOUT=${PKG_TIMEOUT}s"
rm -rf /root/.cache/go-build /root/.ccache 2>/dev/null || true
find dl -type f \( -name '*.tar' -o -name '*.tar.xz' -o -name '*.tar.gz' \
  -o -name '*.tgz' -o -name '*.zip' -o -name '*.tar.zst' \) -delete 2>/dev/null || true
echo "=== 清缓存后磁盘占用 ==="
df -h / /tmp

: > /tmp/failed.txt

find_tgt() {
  local p="$1" t
  for t in "package/$p" package/feeds/*/"$p"; do
    if [ -d "$t" ]; then echo "$t"; return 0; fi
  done
  return 1
}

build_one() {
  local p="$1" tgt log start rc dur pid
  log="/tmp/log-$p.txt"
  if ! tgt=$(find_tgt "$p"); then
    echo "  SKIP $p（树的任何 feed 里都没有这个包）"
    echo "$p  (not found)" >> /tmp/failed.txt
    return 0
  fi

  echo "=== $p  ($tgt)  开始 $(date -u +%H:%M:%S)  超时 ${PKG_TIMEOUT}s"
  start=$(date +%s)
  timeout "$PKG_TIMEOUT" make -j"$(nproc)" "$tgt/compile" > "$log" 2>&1 < /dev/null &
  pid=$!
  while kill -0 "$pid" 2>/dev/null; do
    sleep 25
    kill -0 "$pid" 2>/dev/null || break
    echo "    [$p] 已跑 $(( $(date +%s) - start ))s｜日志 $(wc -l < "$log" 2>/dev/null || echo 0) 行｜$(tail -1 "$log" 2>/dev/null | cut -c1-90)"
  done
  wait "$pid"; rc=$?
  dur=$(( $(date +%s) - start ))

  if [ "$rc" -eq 0 ]; then
    echo "  OK $p (${dur}s)"
  elif [ "$rc" -eq 124 ]; then
    echo "  TIMEOUT $p（超过 ${PKG_TIMEOUT}s，最后 30 行如下）"
    tail -30 "$log"
    echo "$p  (timeout ${PKG_TIMEOUT}s, 看 log-$p.txt)" >> /tmp/failed.txt
  else
    echo "  FAIL $p (rc=$rc, ${dur}s，最后 30 行如下)"
    tail -30 "$log"
    echo "$p  (compile failed rc=$rc, 看 log-$p.txt)" >> /tmp/failed.txt
  fi
}

for p in luci-app-passwall luci-i18n-passwall-zh-cn \
         luci-app-passwall2 luci-i18n-passwall2-zh-cn \
         luci-app-openclash luci-i18n-openclash-zh-cn \
         luci-app-nikki luci-i18n-nikki-zh-cn \
         luci-app-ssr-plus luci-i18n-ssr-plus-zh-cn \
         luci-app-homeproxy luci-i18n-homeproxy-zh-cn ; do
  build_one "$p"
done

for p in xray-core sing-box mihomo shadowsocks-rust \
         shadowsocksr-libev chinadns-ng dns2socks microsocks \
         simple-obfs v2ray-plugin \
         v2ray-geoip v2ray-geosite geoview dns2tcp tcping lyaml \
         nikki lua libuci-lua luci-compat luci-lib-jsonc \
         luasocket luci-lib-nixio \
         ip-full dnsmasq-full coreutils coreutils-base64 coreutils-nohup \
         coreutils-timeout resolveip unzip flock ca-bundle curl bash ruby ruby-yaml \
         jshn cgi-io jsonfilter sqlite3-cli usign yq \
         ucode-mod-digest ucode-mod-math ucode-mod-uloop \
         kmod-tun kmod-nft-tproxy kmod-nft-socket kmod-inet-diag kmod-dummy ; do
  build_one "$p"
done

echo "=== 失败清单 ==="
cat /tmp/failed.txt || true

{ df -h / /tmp; echo; du -sh build_dir staging_dir bin dl 2>/dev/null; } > "$DIAG/df-final.txt" 2>&1 || true
dmesg 2>/dev/null | grep -iE 'no space|disk|ext4|blocked out of memory|killed process' | tail -50 > "$DIAG/dmesg.txt" || true
cp /tmp/failed.txt "$DIAG/" 2>/dev/null || true
cp /tmp/log-*.txt "$DIAG/" 2>/dev/null || true
echo "=== 诊断已落 $DIAG ==="
ls -lh "$DIAG" 2>/dev/null || true
