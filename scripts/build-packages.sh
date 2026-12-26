#!/bin/bash
# 单文件代理插件闸门（2026-12-25 v4：修正 apk 依赖名）
#
# 唯一的交付目标：五条线各出一个 proxy-bundle-<面板>.apk，装进对应固件就能用。
# 直装装配：面板/核心/依赖照常 make 编出 ipkg，再用 apk mkpkg 直接打成单包，
# 不经过 kconfig 元包符号与包扫描（12-24 实测那条路会 No rule to make target）。
# kmod 不写进在线 Depends（派生内核在公开源没有对应 kmod），改为包内私有目录
# /usr/lib/proxy-kmod 内嵌 + postinst 按运行内核释放并 depmod。
#
# 坑位：
#  1) 逐个面板编；首个面板给 5400s，失败重试 3600s，打包前补编缺失核心。
#  2) passwall/passwall2 的 Shadowsocks Rust 默认开会拉整条 Rust 工具链，显式关掉。
#  3) 合并拷 IDIR 层 build_dir/<包>/ipkg-*/<包>/，由 merge-bundle.sh 处理。
#  4) 条件依赖（+CONFIG:包名）丢弃，避免拉 naiveproxy/rust 编译风暴。
#  5) 被合并包自身 Depends 取并集作为用户态依赖；kmod 摘除；
#     【v4 关键】OpenWrt 元数据里的 '+' 是 Makefile 选中前缀，OpenWrt 自己的 apk
#     打包后端会剥掉；直装 mkpkg 不会剥，必须在传入前 sed 去掉，否则 .PKGINFO 里
#     依赖名变成 "+ca-bundle"，设备 apk add 时逐个报 no such package。
#  6) 不要 rm tmp/.packageinfo / tmp/.config-package.in：会让 prepare-tmpinfo rc=2。
#  7) 收尾把 bin 下 kmod-*.apk 移到诊断目录，避免 yml 的 find 把散包传上 release。
set -uo pipefail

cd /tmp/pw || exit 1
OUT=/tmp/out/proxy-apks
DIAG=$OUT/diag
mkdir -p "$OUT/bundle" "$DIAG"

[ -f "$GITHUB_WORKSPACE/scripts/merge-bundle.sh" ] || { echo "::error::找不到 scripts/merge-bundle.sh"; exit 1; }
cp "$GITHUB_WORKSPACE/scripts/merge-bundle.sh" /tmp/pw/merge-bundle.sh
chmod +x /tmp/pw/merge-bundle.sh

PANEL_DIRS="luci-app-passwall luci-app-passwall2 luci-app-openclash luci-app-nikki luci-app-homeproxy"
I18N="luci-i18n-passwall-zh-cn luci-i18n-passwall2-zh-cn luci-i18n-nikki-zh-cn luci-i18n-homeproxy-zh-cn"
CORES="xray-core sing-box mihomo nikki"
KMODS="${KMODS_OVERRIDE:-kmod-tun kmod-nft-tproxy kmod-nft-socket kmod-inet-diag kmod-netlink-diag kmod-dummy}"
KMOD_DROP="${KMOD_DROP:-}"
KMOD_EXTRA="${KMOD_EXTRA:-}"
BUNDLES="passwall passwall2 openclash nikki homeproxy"
BUNDLE_VERSION="1.0.0-r1"
declare -A BPK KEMBED BDEPS BDESC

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
  mf=$(awk -v p="$1" '$1=="Source-Makefile:"{sm=$2} $1=="Package:"&&$2==p{print sm;exit}' tmp/.packageinfo 2>/dev/null)
  dir=${mf%/Makefile}
  if [ -n "$mf" ] && [ -d "$dir" ]; then
    case "$dir" in package/*) echo "$dir";; *) echo "package/$dir";; esac
    return 0
  fi
  return 1
}

# ---------- 1. 计算每个整合包要并入什么、在线依赖是什么 ----------
gen() {
  local name="$1" title="$2" pkgs="$3" extra m kdeps udeps klist allk d
  BPK["$name"]="$pkgs"
  BDESC["$name"]="$title"
  extra=$(awk -v pkgs="$pkgs" 'BEGIN{n=split(pkgs,a," ");for(i=1;i<=n;i++)want[a[i]]=1} /^Package: /{p=$2} /^Depends: /{if(want[p]){s=$0;sub(/^Depends: /,"",s);print s}}' tmp/.packageinfo 2>/dev/null | tr ' ' '\n' | grep -E '^\+?[a-zA-Z0-9][a-zA-Z0-9._-]*$' | sort -u)
  for m in $pkgs; do extra=$(printf '%s\n' "$extra" | grep -vx "+$m" | grep -vx "$m"); done
  extra=$(printf '%s\n' "$extra" | grep -v '^$' | tr '\n' ' ')
  kdeps=$(printf '%s\n' "$extra" | tr ' ' '\n' | grep -oE '^[+]?kmod-[a-z0-9][a-z0-9-]*$' | sed 's/^+//' | sort -u)
  udeps=$(printf '%s\n' "$extra" | tr ' ' '\n' \
          | grep -vE '^[+]?kmod-' | grep -v '^$' \
          | sed -E 's/^\+//' \
          | grep -E '^[a-z0-9][a-z0-9._-]*$' \
          | sort -u | tr '\n' ' ')
  for d in $KMOD_DROP; do [ -n "$d" ] && kdeps=$(printf '%s\n' "$kdeps" | grep -vx "$d"); done
  klist="$kdeps"
  for d in $KMODS $KMOD_EXTRA; do
    [ -n "$d" ] || continue
    case " $KMOD_DROP " in *" $d "*) continue ;; esac
    klist="$klist $d"
  done
  allk=$( { kmod_closure "$klist"; printf '%s\n' "$klist"; } | tr ' ' '\n' | grep -E '^kmod-' | sort -u)
  for d in $KMOD_DROP; do [ -n "$d" ] && allk=$(printf '%s\n' "$allk" | grep -vx "$d"); done
  KEMBED["$name"]=$(printf '%s\n' "$allk" | sed '/^$/d' | tr '\n' ' ')
  BDEPS["$name"]="$udeps"
  echo "  $name：在线依赖 $(printf '%s' "$udeps" | wc -w) 个｜内嵌 kmod $(printf '%s' "${KEMBED[$name]}" | wc -w) 个"
  echo "    在线依赖: $udeps"
  echo "    内嵌 kmod: ${KEMBED[$name]}"
}

echo "=== 计算五个整合包内容"
gen passwall  "PassWall 整合包（含核心与中文）"   "luci-app-passwall luci-i18n-passwall-zh-cn xray-core sing-box libcronet chinadns-ng dns2socks microsocks simple-obfs-client ipt2socks haproxy smartdns v2ray-plugin v2ray-geoip v2ray-geosite geoview dns2tcp tcping lyaml"
gen passwall2 "PassWall2 整合包（含核心与中文）"  "luci-app-passwall2 luci-i18n-passwall2-zh-cn xray-core sing-box libcronet chinadns-ng dns2socks microsocks simple-obfs-client ipt2socks haproxy v2ray-plugin v2ray-geoip v2ray-geosite geoview dns2tcp tcping lyaml"
gen openclash "OpenClash 整合包（含 mihomo 与中文）" "luci-app-openclash mihomo geoview"
gen nikki     "Nikki 整合包（含 mihomo 与中文）"     "luci-app-nikki luci-i18n-nikki-zh-cn nikki mihomo"
gen homeproxy "HomeProxy 整合包（含 sing-box 与中文）" "luci-app-homeproxy luci-i18n-homeproxy-zh-cn sing-box libcronet"

AUX=""
for n in $BUNDLES; do for p in ${BPK[$n]}; do AUX="$AUX $p"; done; done
AUX="$(echo $AUX | tr ' ' '\n' | sort -u)"

# ---------- 2. 裁 .config ----------
echo "=== 裁剪 .config"
cp .config .config.full.bak
BEFORE=$(grep -c '^CONFIG_PACKAGE_.*=y' .config.full.bak)
grep -v '^CONFIG_PACKAGE_' .config | grep -v '^# CONFIG_PACKAGE_' > .config.pruned
mv .config.pruned .config
for p in $PANEL_DIRS $I18N $CORES $KMODS $AUX; do echo "CONFIG_PACKAGE_$p=y" >> .config; done
echo "CONFIG_PACKAGE_mihomo-meta=y" >> .config
for pfx in luci-app-passwall luci-app-passwall2; do
  for k in INCLUDE_Shadowsocks_Rust_Client INCLUDE_Shadowsocks_Rust_Server; do
    echo "# CONFIG_PACKAGE_${pfx}_${k} is not set" >> .config
  done
done
# 不要 rm tmp/.packageinfo / tmp/.config-package.in（会让 prepare-tmpinfo 失败）。
make defconfig > /tmp/log-defconfig-prune.txt 2>&1
AFTER=$(grep -c '^CONFIG_PACKAGE_.*=y' .config)
echo "裁剪前 ${BEFORE} 个包 =y，裁剪+defconfig 后 ${AFTER} 个"
for p in $PANEL_DIRS $I18N $CORES $KMODS; do
  grep -q "^CONFIG_PACKAGE_$p=[ym]" .config || echo "  注意：$p 没进 .config"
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

for p in $PANEL_DIRS; do
  grep -q "^$p (compile failed)" /tmp/failed.txt || continue
  tgt=$(find_tgt "$p") || continue
  echo "=== 重试面板 $p"
  if run_make "$p-retry" 3600 "/tmp/log-$p-retry.txt" "$tgt/compile"; then
    sed -i "/^$p (compile failed)$/d" /tmp/failed.txt
  fi
done

# ---------- 4. 补编核心/辅助包 ----------
for p in $CORES $AUX; do
  ad=$(alias_pkg "$p")
  ls -d build_dir/target-*/"$ad"/ipkg-* >/dev/null 2>&1 && continue
  tgt=$(find_tgt "$ad") || { echo "  (跳过 $p：不在树里)"; continue; }
  echo "=== 补编 $p"
  run_make "dep-$ad" 2400 "/tmp/log-dep-$ad.txt" "$tgt/compile" || echo "$p (dep compile failed)" >> /tmp/failed.txt
done

# ---------- 5. 收集内嵌 kmod 的 .ko ----------
echo "=== 收集内嵌内核模块"
find build_dir -type f -name '*.ko' -path '*ipkg*' 2>/dev/null > /tmp/all-ko.txt || true
for n in $BUNDLES; do
  EMBED="kmod-embed/proxy-bundle-$n"
  rm -rf "$EMBED"; mkdir -p "$EMBED"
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
done
ls -1 kmod-embed/*/ 2>/dev/null | sed 's#/$##' > "$DIAG/kmod-embed-panels.txt" 2>/dev/null || true

# ---------- 6. 直装装配 ----------
assemble_direct() {
  local n="$1" name="proxy-bundle-$n" arch hostbin idir deps key out scripts signopt bdir
  arch=$(grep -m1 '^CONFIG_TARGET_ARCH_PACKAGES=' .config 2>/dev/null | cut -d'"' -f2)
  bdir=$(ls -d build_dir/target-* 2>/dev/null | head -1)
  [ -n "$arch" ] || arch=$(printf '%s\n' "$bdir" | sed 's#.*/target-##; s#_.*$##')
  hostbin=staging_dir/host/bin
  [ -x "$hostbin/apk" ] || { echo "  [直装] 找不到 $hostbin/apk"; return 1; }
  [ -n "$bdir" ] || { echo "  [直装] 找不到 build_dir/target-*"; return 1; }
  idir="/tmp/asm-$name"
  rm -rf "$idir"; mkdir -p "$idir"
  echo "  [直装] arch=$arch"
  sh /tmp/pw/merge-bundle.sh "$idir" "$bdir" ${BPK[$n]} > "/tmp/merge-$n.log" 2>&1
  if [ $? -ne 0 ]; then echo "  [直装] 合并失败："; tail -8 "/tmp/merge-$n.log"; return 1; fi
  grep -E '^  \+' "/tmp/merge-$n.log" | head -30 | sed 's/^/    /'
  if ls kmod-embed/"$name"/*.dat >/dev/null 2>&1; then
    mkdir -p "$idir/usr/lib/proxy-kmod"
    cp kmod-embed/"$name"/*.dat "$idir/usr/lib/proxy-kmod/"
    echo "  [直装] 内嵌模块 $(ls kmod-embed/"$name"/*.dat | wc -l) 个"
  fi
  # PassWall 版本缓存：bundle 直装把 luci-app-passwall 等包合并进单个 apk，
  # 设备 apk 数据库里没有独立的 luci-app-passwall 包，api.get_version() 返回空串，
  # 导致 subscribe.lua:1910 拼 UA 与 controller/passwall.lua:907 写 passwall-version
  # 两处 nil 拼接崩溃（订阅报错 / 下载备份 HTTP 500）。
  # 安装即写缓存，并由 init.d 在每次开机时重建（/tmp 为 tmpfs）。
  # 放在 kmod 释放逻辑之前，避免无内嵌 kmod 时提前 exit 0 跳过。
  VER_HOOK=""
  VER_INITD=""
  case "$n" in
    passwall|passwall2)
      VER_INITD="/etc/init.d/proxy-bundle-$n-version"
      VER_HOOK="# PassWall 版本缓存（bundle 直装无独立 luci-app-passwall 包元数据）
mkdir -p /tmp/etc/passwall_tmp
echo '$BUNDLE_VERSION' > /tmp/etc/passwall_tmp/passwall_version
$VER_INITD enable >/dev/null 2>&1 || true"
      mkdir -p "$idir/etc/init.d"
      cat > "$idir$VER_INITD" <<EOF
#!/bin/sh /etc/rc.common
START=99
start() {
  mkdir -p /tmp/etc/passwall_tmp
  echo '$BUNDLE_VERSION' > /tmp/etc/passwall_tmp/passwall_version
}
EOF
      chmod +x "$idir$VER_INITD"
      ;;
  esac

  scripts="/tmp/apkscripts-$name"; rm -rf "$scripts"; mkdir -p "$scripts"
  printf '#!/bin/sh\n' > "$scripts/post-install"
  [ -z "$VER_HOOK" ] || printf '%s\n' "$VER_HOOK" >> "$scripts/post-install"
  cat >> "$scripts/post-install" <<'EOS'
SD=/usr/lib/proxy-kmod
[ -d "$SD" ] || exit 0
KV=$(uname -r)
DD=/lib/modules/$KV
mkdir -p "$DD" 2>/dev/null
for f in "$SD"/*.ko.dat; do
  [ -e "$f" ] || continue
  t="$DD/$(basename "$f" .dat)"
  [ -e "$t" ] || cp "$f" "$t" 2>/dev/null
done
/sbin/depmod -a "$KV" 2>/dev/null || /sbin/depmod -a 2>/dev/null || true
EOS
  echo 'exit 0' >> "$scripts/post-install"
  cp "$scripts/post-install" "$scripts/post-upgrade"
  printf '#!/bin/sh\n/sbin/depmod -a 2>/dev/null || true\n' > "$scripts/pre-deinstall"
  [ -z "$VER_INITD" ] || echo "$VER_INITD disable >/dev/null 2>&1 || true" >> "$scripts/pre-deinstall"
  echo 'exit 0' >> "$scripts/pre-deinstall"
  chmod +x "$scripts"/* 2>/dev/null || true
  deps="${BDEPS[$n]}"
  key="$PWD/private-key.pem"; signopt=""
  [ -f "$key" ] && signopt="--sign $key"
  mkdir -p "$OUT/bundle"
  out="$OUT/bundle/$name-$BUNDLE_VERSION.apk"; rm -f "$out"
  SOURCE_DATE_EPOCH=0 "$hostbin/fakeroot" "$hostbin/apk" mkpkg \
    --info "name:$name" --info "version:$BUNDLE_VERSION" \
    --info "tags:openwrt:section=net" \
    --info "description:${BDESC[$n]:-$name}" \
    --info "arch:$arch" --info "license:MIT" \
    --info "origin:proxy-bundle" --info "url:" --info "maintainer:" \
    --info "depends:$deps" \
    --script "post-install:$scripts/post-install" \
    --script "post-upgrade:$scripts/post-upgrade" \
    --script "pre-deinstall:$scripts/pre-deinstall" \
    --files "$idir" $signopt --output "$out" > "/tmp/mkpkg-$n.log" 2>&1
  if [ -s "$out" ]; then
    echo "  [直装] OK $(basename "$out") ($(du -h "$out" | cut -f1))"
    return 0
  fi
  echo "  [直装] mkpkg 失败："; tail -10 "/tmp/mkpkg-$n.log" 2>/dev/null; return 1
}

echo "=== 打整合包"
for n in $BUNDLES; do
  echo "--- proxy-bundle-$n"
  if assemble_direct "$n"; then
    :
  else
    echo "bundle-$n (failed)" >> /tmp/failed.txt
  fi
done

echo "=== 面板/核心 apk 到位情况"
for p in $PANEL_DIRS $I18N $CORES $KMODS; do
  ap=$(alias_pkg "$p")
  if find bin/packages bin/targets -name "$ap-*.apk" 2>/dev/null | grep -q .; then echo "  OK $p"; else echo "  缺 $p"; echo "$p (missing)" >> /tmp/failed.txt; fi
done

# 把 kmod 散 apk 移出 bin，避免 yml 收尾 find 把它们发布到 release。
mkdir -p "$DIAG/kmod-apk-stash"
find bin -type f -name 'kmod-*.apk' -exec mv -n {} "$DIAG/kmod-apk-stash/" \; 2>/dev/null || true

echo "=== 整合包清单"
ls -lh "$OUT/bundle" 2>/dev/null || true
echo "=== 失败清单"
cat /tmp/failed.txt 2>/dev/null || true

{ df -h / /tmp; echo; du -sh build_dir staging_dir bin dl 2>/dev/null; echo; echo "apk 总数: $(find bin/packages bin/targets -name '*.apk' | wc -l)"; } > "$DIAG/df-final.txt" 2>&1 || true
dmesg 2>/dev/null | grep -iE 'no space|ext4|out of memory|killed process' | tail -30 > "$DIAG/dmesg.txt" 2>/dev/null || true
cp /tmp/failed.txt "$DIAG/" 2>/dev/null || true
cp /tmp/failed.txt "$OUT/" 2>/dev/null || true
cp /tmp/log-*.txt "$DIAG/" 2>/dev/null || true
cp /tmp/merge-*.log /tmp/mkpkg-*.log "$DIAG/" 2>/dev/null || true
echo "=== 诊断已落 $DIAG"
