# 最近一轮构建诊断

| 项 | 值 |
| --- | --- |
| job 结论 | success |
| 触发 | workflow_dispatch / main |
| 提交 | 8b20a94b |
| 时间(UTC) | 2026-12-17T07:30:28Z |

## 磁盘
```
Filesystem            Size  Used Avail Use% Mounted on
/dev/mapper/cow-root  145G   47G   98G  33% /
/dev/mapper/cow-root  145G   47G   98G  33% /

20G	/tmp/pw/build_dir
2.5G	/tmp/pw/staging_dir
319M	/tmp/pw/bin
3.2G	/tmp/pw/dl
```

## 失败/跳过清单
```
proxy-bundle-ssr-plus 缺料: shadowsocksr-libev-ssr-check shadowsocksr-libev-ssr-local shadowsocksr-libev-ssr-nat shadowsocksr-libev-ssr-redir shadowsocksr-libev-ssr-server
```

## 整合包结果
```
total 199M
-rw-r--r-- 1 runner runner 27M Dec 17 07:30 proxy-bundle-homeproxy-1.0.0-r1.apk
-rw-r--r-- 1 runner runner 19M Dec 17 07:16 proxy-bundle-nikki-1.0.0-r1.apk
-rw-r--r-- 1 runner runner 30M Dec 17 07:15 proxy-bundle-openclash-1.0.0-r1.apk
-rw-r--r-- 1 runner runner 54M Dec 17 07:06 proxy-bundle-passwall-1.0.0-r1.apk
-rw-r--r-- 1 runner runner 53M Dec 17 07:13 proxy-bundle-passwall2-1.0.0-r1.apk
-rw-r--r-- 1 runner runner 19M Dec 17 07:28 proxy-bundle-ssr-plus-1.0.0-r1.apk
```

## log-bundle-homeproxy.txt 尾部 30 行
```
( echo "#!/bin/sh"; echo "[ -s "\${IPKG_INSTROOT}/lib/functions.sh" ] || exit 0"; echo ". \${IPKG_INSTROOT}/lib/functions.sh"; echo 'export root="${IPKG_INSTROOT}"'; echo 'export pkgname="proxy-bundle-homeproxy"'; echo "default_prerm"; [ ! -f /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/apk-aarch64_cortex-a53/proxy-bundle-homeproxy/prerm-pkg ] || sed '/^\s*#!/d' "/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/apk-aarch64_cortex-a53/proxy-bundle-homeproxy/prerm-pkg"; ) > /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/apk-aarch64_cortex-a53/proxy-bundle-homeproxy/pre-deinstall;
[ ! -f /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/apk-aarch64_cortex-a53/proxy-bundle-homeproxy/postrm ] || sed -zi 's/^\s*#!/#!/' "/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/apk-aarch64_cortex-a53/proxy-bundle-homeproxy/postrm";
if [ -n "" ]; then echo  > /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-homeproxy/lib/apk/packages/proxy-bundle-homeproxy.rusers; fi;
if [ -n "" ]; then echo  > /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-homeproxy/lib/apk/packages/proxy-bundle-homeproxy.alternatives; fi;
(cd /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-homeproxy && find . -type f,l -printf "/%P\n" | sort > /tmp/pw/tmp/proxy-bundle-homeproxy.list && mv /tmp/pw/tmp/proxy-bundle-homeproxy.list /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-homeproxy/lib/apk/packages/proxy-bundle-homeproxy.list)
# Move conffiles to IDIR and build conffiles_static with csums
if [ -f /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/apk-aarch64_cortex-a53/proxy-bundle-homeproxy/conffiles ]; then mv -f /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/apk-aarch64_cortex-a53/proxy-bundle-homeproxy/conffiles /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-homeproxy/lib/apk/packages/proxy-bundle-homeproxy.conffiles; for file in $(cat /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-homeproxy/lib/apk/packages/proxy-bundle-homeproxy.conffiles); do [ -f /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-homeproxy/$file ] || continue; csum=$(/tmp/pw/staging_dir/host/bin/mkhash sha256 /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-homeproxy/$file); echo $file $csum >> /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-homeproxy/lib/apk/packages/proxy-bundle-homeproxy.conffiles_static; done; fi
# Some package (base-files) manually append stuff to conffiles
# Append stuff from it and delete the CONTROL directory since everything else should be migrated
if [ -f /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-homeproxy/CONTROL/conffiles ]; then echo $(IDIR_proxy-bundle-homeproxy)/CONTROL/conffiles >> /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-homeproxy/lib/apk/packages/proxy-bundle-homeproxy.conffiles; for file in $(cat /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-homeproxy/CONTROL/conffiles); do [ -f /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-homeproxy/$file ] || continue; csum=$(/tmp/pw/staging_dir/host/bin/mkhash sha256 /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-homeproxy/$file); echo $file $csum >> /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-homeproxy/lib/apk/packages/proxy-bundle-homeproxy.conffiles_static; done; rm -rf /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-homeproxy/CONTROL/conffiles; fi
if [ -z "$(ls -A /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-homeproxy/CONTROL 2>/dev/null)" ]; then rm -rf /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-homeproxy/CONTROL; else echo "CONTROL directory /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-homeproxy/CONTROL is not empty! This is not right and should be checked!" >&2; exit 1; fi
SOURCE_DATE_EPOCH=0 /tmp/pw/staging_dir/host/bin/fakeroot /tmp/pw/staging_dir/host/bin/apk mkpkg --info "name:proxy-bundle-homeproxy" --info "version:1.0.0-r1" --info "tags:openwrt:section=net"  --info "description:HomeProxy 整合包（含 sing-box 与中文）" --info "arch:aarch64_cortex-a53" --info "license:MIT" --info "origin:feeds/base/proxy-bundle-homeproxy" --info "url:" --info "maintainer:" --info "provides:proxy-bundle-homeproxy-any"  --script "post-install:/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/apk-aarch64_cortex-a53/proxy-bundle-homeproxy/post-install" --script "post-upgrade:/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/apk-aarch64_cortex-a53/proxy-bundle-homeproxy/post-upgrade" --script "pre-deinstall:/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/apk-aarch64_cortex-a53/proxy-bundle-homeproxy/pre-deinstall" --info "depends:libc luci-base kmod-tun kmod-nft-tproxy kmod-nft-socket kmod-inet-diag ip-full dnsmasq-full curl ca-bundle bash jshn jsonfilter cgi-io unzip flock resolveip lua libuci-lua luci-compat luci-lib-jsonc luasocket luci-lib-nixio coreutils coreutils-base64 coreutils-nohup coreutils-timeout usign yq sqlite3-cli ucode-mod-digest ucode-mod-math ucode-mod-uloop ruby ruby-yaml ca-bundle firewall4 kmod-inet-diag kmod-netlink-diag kmod-nft-tproxy kmod-tun ucode-mod-digest" --files "/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-homeproxy" --sign /tmp/pw/private-key.pem --output "/tmp/pw/bin/packages/aarch64_cortex-a53/base/proxy-bundle-homeproxy-1.0.0-r1.apk"
rm -rf /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/.pkgdir/proxy-bundle-homeproxy.installed /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/.pkgdir/proxy-bundle-homeproxy
mkdir -p /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/.pkgdir/proxy-bundle-homeproxy
install -d -m0755 /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/.pkgdir/proxy-bundle-homeproxy
sh /tmp/pw/merge-bundle.sh "/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/.pkgdir/proxy-bundle-homeproxy" "/tmp/pw/build_dir/target-aarch64_cortex-a53_musl" luci-app-homeproxy luci-i18n-homeproxy-zh-cn sing-box libcronet
合并 4 个包到整合包根目录
  + luci-app-homeproxy (35 个文件 ← luci-app-homeproxy/ipkg-all/luci-app-homeproxy)
  + luci-i18n-homeproxy-zh-cn (3 个文件 ← luci-app-homeproxy/ipkg-all/luci-i18n-homeproxy-zh-cn)
  + sing-box (9 个文件 ← sing-box-full/sing-box-1.14.9/ipkg-aarch64_cortex-a53/sing-box)
  + libcronet (2 个文件 ← libcronet-154.0.8037.49~467414d8/ipkg-aarch64_cortex-a53/libcronet)
合并完成，包根文件数：40
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/.pkgdir/proxy-bundle-homeproxy.installed
mkdir -p /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/root-airoha/stamp
SHELL= flock /tmp/pw/tmp/.root-copy.flock -c 'cp -fpR /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/.pkgdir/proxy-bundle-homeproxy/. /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/root-airoha/'
touch /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/root-airoha/stamp/.proxy-bundle-homeproxy_installed
echo "proxy-bundle-homeproxy" >> /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/pkginfo/proxy-bundle-homeproxy.default.install
make[2]: Leaving directory '/tmp/pw/package/proxy-bundle-homeproxy'
time: package/proxy-bundle-homeproxy/compile#8.06#0.64#8.68
make[1]: Leaving directory '/tmp/pw'
```

## log-bundle-nikki.txt 尾部 30 行
```
( echo "#!/bin/sh"; echo "[ -s "\${IPKG_INSTROOT}/lib/functions.sh" ] || exit 0"; echo ". \${IPKG_INSTROOT}/lib/functions.sh"; echo 'export root="${IPKG_INSTROOT}"'; echo 'export pkgname="proxy-bundle-nikki"'; echo "default_prerm"; [ ! -f /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/apk-aarch64_cortex-a53/proxy-bundle-nikki/prerm-pkg ] || sed '/^\s*#!/d' "/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/apk-aarch64_cortex-a53/proxy-bundle-nikki/prerm-pkg"; ) > /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/apk-aarch64_cortex-a53/proxy-bundle-nikki/pre-deinstall;
[ ! -f /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/apk-aarch64_cortex-a53/proxy-bundle-nikki/postrm ] || sed -zi 's/^\s*#!/#!/' "/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/apk-aarch64_cortex-a53/proxy-bundle-nikki/postrm";
if [ -n "" ]; then echo  > /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-nikki/lib/apk/packages/proxy-bundle-nikki.rusers; fi;
if [ -n "" ]; then echo  > /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-nikki/lib/apk/packages/proxy-bundle-nikki.alternatives; fi;
(cd /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-nikki && find . -type f,l -printf "/%P\n" | sort > /tmp/pw/tmp/proxy-bundle-nikki.list && mv /tmp/pw/tmp/proxy-bundle-nikki.list /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-nikki/lib/apk/packages/proxy-bundle-nikki.list)
# Move conffiles to IDIR and build conffiles_static with csums
if [ -f /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/apk-aarch64_cortex-a53/proxy-bundle-nikki/conffiles ]; then mv -f /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/apk-aarch64_cortex-a53/proxy-bundle-nikki/conffiles /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-nikki/lib/apk/packages/proxy-bundle-nikki.conffiles; for file in $(cat /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-nikki/lib/apk/packages/proxy-bundle-nikki.conffiles); do [ -f /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-nikki/$file ] || continue; csum=$(/tmp/pw/staging_dir/host/bin/mkhash sha256 /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-nikki/$file); echo $file $csum >> /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-nikki/lib/apk/packages/proxy-bundle-nikki.conffiles_static; done; fi
# Some package (base-files) manually append stuff to conffiles
# Append stuff from it and delete the CONTROL directory since everything else should be migrated
if [ -f /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-nikki/CONTROL/conffiles ]; then echo $(IDIR_proxy-bundle-nikki)/CONTROL/conffiles >> /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-nikki/lib/apk/packages/proxy-bundle-nikki.conffiles; for file in $(cat /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-nikki/CONTROL/conffiles); do [ -f /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-nikki/$file ] || continue; csum=$(/tmp/pw/staging_dir/host/bin/mkhash sha256 /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-nikki/$file); echo $file $csum >> /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-nikki/lib/apk/packages/proxy-bundle-nikki.conffiles_static; done; rm -rf /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-nikki/CONTROL/conffiles; fi
if [ -z "$(ls -A /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-nikki/CONTROL 2>/dev/null)" ]; then rm -rf /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-nikki/CONTROL; else echo "CONTROL directory /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-nikki/CONTROL is not empty! This is not right and should be checked!" >&2; exit 1; fi
SOURCE_DATE_EPOCH=0 /tmp/pw/staging_dir/host/bin/fakeroot /tmp/pw/staging_dir/host/bin/apk mkpkg --info "name:proxy-bundle-nikki" --info "version:1.0.0-r1" --info "tags:openwrt:section=net"  --info "description:Nikki 整合包（含 mihomo 与中文）" --info "arch:aarch64_cortex-a53" --info "license:MIT" --info "origin:feeds/base/proxy-bundle-nikki" --info "url:" --info "maintainer:" --info "provides:proxy-bundle-nikki-any"  --script "post-install:/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/apk-aarch64_cortex-a53/proxy-bundle-nikki/post-install" --script "post-upgrade:/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/apk-aarch64_cortex-a53/proxy-bundle-nikki/post-upgrade" --script "pre-deinstall:/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/apk-aarch64_cortex-a53/proxy-bundle-nikki/pre-deinstall" --info "depends:libc luci-base kmod-tun kmod-nft-tproxy kmod-nft-socket kmod-inet-diag ip-full dnsmasq-full curl ca-bundle bash jshn jsonfilter cgi-io unzip flock resolveip lua libuci-lua luci-compat luci-lib-jsonc luasocket luci-lib-nixio coreutils coreutils-base64 coreutils-nohup coreutils-timeout usign yq sqlite3-cli ucode-mod-digest ucode-mod-math ucode-mod-uloop ruby ruby-yaml ca-bundle curl ip-full kmod-dummy kmod-inet-diag kmod-nft-socket kmod-nft-tproxy kmod-tun luci-base yq firewall4" --files "/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-nikki" --sign /tmp/pw/private-key.pem --output "/tmp/pw/bin/packages/aarch64_cortex-a53/base/proxy-bundle-nikki-1.0.0-r1.apk"
rm -rf /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/.pkgdir/proxy-bundle-nikki.installed /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/.pkgdir/proxy-bundle-nikki
mkdir -p /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/.pkgdir/proxy-bundle-nikki
install -d -m0755 /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/.pkgdir/proxy-bundle-nikki
sh /tmp/pw/merge-bundle.sh "/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/.pkgdir/proxy-bundle-nikki" "/tmp/pw/build_dir/target-aarch64_cortex-a53_musl" luci-app-nikki luci-i18n-nikki-zh-cn nikki mihomo
合并 4 个包到整合包根目录
  + luci-app-nikki (11 个文件 ← luci-app-nikki/ipkg-all/luci-app-nikki)
  + luci-i18n-nikki-zh-cn (3 个文件 ← luci-app-nikki/ipkg-all/luci-i18n-nikki-zh-cn)
  + nikki (19 个文件 ← nikki-2026.12.12/ipkg-aarch64_cortex-a53/nikki)
  + mihomo (3 个文件 ← mihomo-1.19.35/ipkg-aarch64_cortex-a53/mihomo)
合并完成，包根文件数：29
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/.pkgdir/proxy-bundle-nikki.installed
mkdir -p /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/root-airoha/stamp
SHELL= flock /tmp/pw/tmp/.root-copy.flock -c 'cp -fpR /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/.pkgdir/proxy-bundle-nikki/. /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/root-airoha/'
touch /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/root-airoha/stamp/.proxy-bundle-nikki_installed
echo "proxy-bundle-nikki" >> /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/pkginfo/proxy-bundle-nikki.default.install
make[2]: Leaving directory '/tmp/pw/package/proxy-bundle-nikki'
time: package/proxy-bundle-nikki/compile#1.44#0.52#1.94
make[1]: Leaving directory '/tmp/pw'
```

## log-bundle-openclash.txt 尾部 30 行
```
( echo "#!/bin/sh"; echo 'export PKG_UPGRADE=1'; [ ! -f /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/apk-aarch64_cortex-a53/proxy-bundle-openclash/post-install ] || sed '/^\s*#!/d' "/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/apk-aarch64_cortex-a53/proxy-bundle-openclash/post-install"; ) > /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/apk-aarch64_cortex-a53/proxy-bundle-openclash/post-upgrade;
( echo "#!/bin/sh"; echo "[ -s "\${IPKG_INSTROOT}/lib/functions.sh" ] || exit 0"; echo ". \${IPKG_INSTROOT}/lib/functions.sh"; echo 'export root="${IPKG_INSTROOT}"'; echo 'export pkgname="proxy-bundle-openclash"'; echo "default_prerm"; [ ! -f /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/apk-aarch64_cortex-a53/proxy-bundle-openclash/prerm-pkg ] || sed '/^\s*#!/d' "/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/apk-aarch64_cortex-a53/proxy-bundle-openclash/prerm-pkg"; ) > /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/apk-aarch64_cortex-a53/proxy-bundle-openclash/pre-deinstall;
[ ! -f /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/apk-aarch64_cortex-a53/proxy-bundle-openclash/postrm ] || sed -zi 's/^\s*#!/#!/' "/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/apk-aarch64_cortex-a53/proxy-bundle-openclash/postrm";
if [ -n "" ]; then echo  > /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-openclash/lib/apk/packages/proxy-bundle-openclash.rusers; fi;
if [ -n "" ]; then echo  > /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-openclash/lib/apk/packages/proxy-bundle-openclash.alternatives; fi;
(cd /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-openclash && find . -type f,l -printf "/%P\n" | sort > /tmp/pw/tmp/proxy-bundle-openclash.list && mv /tmp/pw/tmp/proxy-bundle-openclash.list /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-openclash/lib/apk/packages/proxy-bundle-openclash.list)
# Move conffiles to IDIR and build conffiles_static with csums
if [ -f /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/apk-aarch64_cortex-a53/proxy-bundle-openclash/conffiles ]; then mv -f /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/apk-aarch64_cortex-a53/proxy-bundle-openclash/conffiles /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-openclash/lib/apk/packages/proxy-bundle-openclash.conffiles; for file in $(cat /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-openclash/lib/apk/packages/proxy-bundle-openclash.conffiles); do [ -f /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-openclash/$file ] || continue; csum=$(/tmp/pw/staging_dir/host/bin/mkhash sha256 /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-openclash/$file); echo $file $csum >> /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-openclash/lib/apk/packages/proxy-bundle-openclash.conffiles_static; done; fi
# Some package (base-files) manually append stuff to conffiles
# Append stuff from it and delete the CONTROL directory since everything else should be migrated
if [ -f /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-openclash/CONTROL/conffiles ]; then echo $(IDIR_proxy-bundle-openclash)/CONTROL/conffiles >> /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-openclash/lib/apk/packages/proxy-bundle-openclash.conffiles; for file in $(cat /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-openclash/CONTROL/conffiles); do [ -f /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-openclash/$file ] || continue; csum=$(/tmp/pw/staging_dir/host/bin/mkhash sha256 /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-openclash/$file); echo $file $csum >> /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-openclash/lib/apk/packages/proxy-bundle-openclash.conffiles_static; done; rm -rf /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-openclash/CONTROL/conffiles; fi
if [ -z "$(ls -A /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-openclash/CONTROL 2>/dev/null)" ]; then rm -rf /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-openclash/CONTROL; else echo "CONTROL directory /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-openclash/CONTROL is not empty! This is not right and should be checked!" >&2; exit 1; fi
SOURCE_DATE_EPOCH=0 /tmp/pw/staging_dir/host/bin/fakeroot /tmp/pw/staging_dir/host/bin/apk mkpkg --info "name:proxy-bundle-openclash" --info "version:1.0.0-r1" --info "tags:openwrt:section=net"  --info "description:OpenClash 整合包（含 mihomo 与中文）" --info "arch:aarch64_cortex-a53" --info "license:MIT" --info "origin:feeds/base/proxy-bundle-openclash" --info "url:" --info "maintainer:" --info "provides:proxy-bundle-openclash-any"  --script "post-install:/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/apk-aarch64_cortex-a53/proxy-bundle-openclash/post-install" --script "post-upgrade:/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/apk-aarch64_cortex-a53/proxy-bundle-openclash/post-upgrade" --script "pre-deinstall:/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/apk-aarch64_cortex-a53/proxy-bundle-openclash/pre-deinstall" --info "depends:libc luci-base kmod-tun kmod-nft-tproxy kmod-nft-socket kmod-inet-diag ip-full dnsmasq-full curl ca-bundle bash jshn jsonfilter cgi-io unzip flock resolveip lua libuci-lua luci-compat luci-lib-jsonc luasocket luci-lib-nixio coreutils coreutils-base64 coreutils-nohup coreutils-timeout usign yq sqlite3-cli ucode-mod-digest ucode-mod-math ucode-mod-uloop ruby ruby-yaml bash ca-bundle curl dnsmasq-full ip-full kmod-inet-diag kmod-nft-tproxy kmod-tun luci-compat ruby ruby-yaml unzip" --files "/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-openclash" --sign /tmp/pw/private-key.pem --output "/tmp/pw/bin/packages/aarch64_cortex-a53/base/proxy-bundle-openclash-1.0.0-r1.apk"
rm -rf /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/.pkgdir/proxy-bundle-openclash.installed /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/.pkgdir/proxy-bundle-openclash
mkdir -p /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/.pkgdir/proxy-bundle-openclash
install -d -m0755 /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/.pkgdir/proxy-bundle-openclash
sh /tmp/pw/merge-bundle.sh "/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/.pkgdir/proxy-bundle-openclash" "/tmp/pw/build_dir/target-aarch64_cortex-a53_musl" luci-app-openclash mihomo geoview
合并 3 个包到整合包根目录
  + luci-app-openclash (222 个文件 ← luci-app-openclash/ipkg-all/luci-app-openclash)
  + mihomo (3 个文件 ← mihomo-1.19.35/ipkg-aarch64_cortex-a53/mihomo)
  + geoview (2 个文件 ← geoview-0.2.9/ipkg-aarch64_cortex-a53/geoview)
合并完成，包根文件数：223
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/.pkgdir/proxy-bundle-openclash.installed
mkdir -p /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/root-airoha/stamp
SHELL= flock /tmp/pw/tmp/.root-copy.flock -c 'cp -fpR /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/.pkgdir/proxy-bundle-openclash/. /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/root-airoha/'
touch /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/root-airoha/stamp/.proxy-bundle-openclash_installed
echo "proxy-bundle-openclash" >> /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/pkginfo/proxy-bundle-openclash.default.install
make[2]: Leaving directory '/tmp/pw/package/proxy-bundle-openclash'
time: package/proxy-bundle-openclash/compile#5.18#0.89#6.07
make[1]: Leaving directory '/tmp/pw'
```

## log-bundle-passwall.txt 尾部 30 行
```
sh /tmp/pw/merge-bundle.sh "/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall-1.0.0/.pkgdir/proxy-bundle-passwall" "/tmp/pw/build_dir/target-aarch64_cortex-a53_musl" luci-app-passwall luci-i18n-passwall-zh-cn xray-core sing-box libcronet chinadns-ng dns2socks microsocks simple-obfs-client ipt2socks haproxy smartdns v2ray-plugin v2ray-geoip v2ray-geosite geoview dns2tcp tcping lyaml
合并 19 个包到整合包根目录
  + luci-app-passwall (130 个文件 ← luci-app-passwall/ipkg-all/luci-app-passwall)
  + luci-i18n-passwall-zh-cn (3 个文件 ← luci-app-passwall/ipkg-all/luci-i18n-passwall-zh-cn)
  + xray-core (8 个文件 ← Xray-core-26.11.9/ipkg-aarch64_cortex-a53/xray-core)
  + sing-box (9 个文件 ← sing-box-full/sing-box-1.14.9/ipkg-aarch64_cortex-a53/sing-box)
  + libcronet (2 个文件 ← libcronet-154.0.8037.49~467414d8/ipkg-aarch64_cortex-a53/libcronet)
  + chinadns-ng (2 个文件 ← chinadns-ng-2025.08.09/ipkg-aarch64_cortex-a53/chinadns-ng)
  + dns2socks (2 个文件 ← dns2socks-2.1/ipkg-aarch64_cortex-a53/dns2socks)
  + microsocks (7 个文件 ← microsocks-1.0.5/ipkg-aarch64_cortex-a53/microsocks)
  + simple-obfs-client (2 个文件 ← simple-obfs-0.0.5/ipkg-aarch64_cortex-a53/simple-obfs-client)
  + ipt2socks (2 个文件 ← ipt2socks-1.1.4/ipkg-aarch64_cortex-a53/ipt2socks)
  + haproxy (6 个文件 ← haproxy-ssl/haproxy-3.4.9/ipkg-aarch64_cortex-a53/haproxy)
  + smartdns (11 个文件 ← smartdns-Release48.5/ipkg-aarch64_cortex-a53/smartdns)
  + v2ray-plugin (2 个文件 ← v2ray-plugin-5.49.0/ipkg-aarch64_cortex-a53/v2ray-plugin)
  + v2ray-geoip (2 个文件 ← v2ray-geodata/ipkg-all/v2ray-geoip)
  + v2ray-geosite (2 个文件 ← v2ray-geodata/ipkg-all/v2ray-geosite)
  + geoview (2 个文件 ← geoview-0.2.9/ipkg-aarch64_cortex-a53/geoview)
  + dns2tcp (2 个文件 ← dns2tcp-1.1.2/ipkg-aarch64_cortex-a53/dns2tcp)
  + tcping (2 个文件 ← tcping-2020.07.04~db910183/ipkg-aarch64_cortex-a53/tcping)
  + lyaml (6 个文件 ← lyaml-6.2.7/ipkg-aarch64_cortex-a53/lyaml)
合并完成，包根文件数：169
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall-1.0.0/.pkgdir/proxy-bundle-passwall.installed
mkdir -p /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/root-airoha/stamp
SHELL= flock /tmp/pw/tmp/.root-copy.flock -c 'cp -fpR /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall-1.0.0/.pkgdir/proxy-bundle-passwall/. /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/root-airoha/'
touch /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/root-airoha/stamp/.proxy-bundle-passwall_installed
echo "proxy-bundle-passwall" >> /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/pkginfo/proxy-bundle-passwall.default.install
make[2]: Leaving directory '/tmp/pw/package/proxy-bundle-passwall'
time: package/proxy-bundle-passwall/compile#25.23#2.39#27.57
make[1]: Leaving directory '/tmp/pw'
```

## log-bundle-passwall2.txt 尾部 30 行
```
install -d -m0755 /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall2-1.0.0/.pkgdir/proxy-bundle-passwall2
sh /tmp/pw/merge-bundle.sh "/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall2-1.0.0/.pkgdir/proxy-bundle-passwall2" "/tmp/pw/build_dir/target-aarch64_cortex-a53_musl" luci-app-passwall2 luci-i18n-passwall2-zh-cn xray-core sing-box libcronet chinadns-ng dns2socks microsocks simple-obfs-client ipt2socks haproxy v2ray-plugin v2ray-geoip v2ray-geosite geoview dns2tcp tcping lyaml
合并 18 个包到整合包根目录
  + luci-app-passwall2 (110 个文件 ← luci-app-passwall2/ipkg-all/luci-app-passwall2)
  + luci-i18n-passwall2-zh-cn (3 个文件 ← luci-app-passwall2/ipkg-all/luci-i18n-passwall2-zh-cn)
  + xray-core (8 个文件 ← Xray-core-26.11.9/ipkg-aarch64_cortex-a53/xray-core)
  + sing-box (9 个文件 ← sing-box-full/sing-box-1.14.9/ipkg-aarch64_cortex-a53/sing-box)
  + libcronet (2 个文件 ← libcronet-154.0.8037.49~467414d8/ipkg-aarch64_cortex-a53/libcronet)
  + chinadns-ng (2 个文件 ← chinadns-ng-2025.08.09/ipkg-aarch64_cortex-a53/chinadns-ng)
  + dns2socks (2 个文件 ← dns2socks-2.1/ipkg-aarch64_cortex-a53/dns2socks)
  + microsocks (7 个文件 ← microsocks-1.0.5/ipkg-aarch64_cortex-a53/microsocks)
  + simple-obfs-client (2 个文件 ← simple-obfs-0.0.5/ipkg-aarch64_cortex-a53/simple-obfs-client)
  + ipt2socks (2 个文件 ← ipt2socks-1.1.4/ipkg-aarch64_cortex-a53/ipt2socks)
  + haproxy (6 个文件 ← haproxy-ssl/haproxy-3.4.9/ipkg-aarch64_cortex-a53/haproxy)
  + v2ray-plugin (2 个文件 ← v2ray-plugin-5.49.0/ipkg-aarch64_cortex-a53/v2ray-plugin)
  + v2ray-geoip (2 个文件 ← v2ray-geodata/ipkg-all/v2ray-geoip)
  + v2ray-geosite (2 个文件 ← v2ray-geodata/ipkg-all/v2ray-geosite)
  + geoview (2 个文件 ← geoview-0.2.9/ipkg-aarch64_cortex-a53/geoview)
  + dns2tcp (2 个文件 ← dns2tcp-1.1.2/ipkg-aarch64_cortex-a53/dns2tcp)
  + tcping (2 个文件 ← tcping-2020.07.04~db910183/ipkg-aarch64_cortex-a53/tcping)
  + lyaml (6 个文件 ← lyaml-6.2.7/ipkg-aarch64_cortex-a53/lyaml)
合并完成，包根文件数：141
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall2-1.0.0/.pkgdir/proxy-bundle-passwall2.installed
mkdir -p /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/root-airoha/stamp
SHELL= flock /tmp/pw/tmp/.root-copy.flock -c 'cp -fpR /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall2-1.0.0/.pkgdir/proxy-bundle-passwall2/. /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/root-airoha/'
touch /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/root-airoha/stamp/.proxy-bundle-passwall2_installed
echo "proxy-bundle-passwall2" >> /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/pkginfo/proxy-bundle-passwall2.default.install
make[2]: Leaving directory '/tmp/pw/package/proxy-bundle-passwall2'
time: package/proxy-bundle-passwall2/compile#24.79#2.15#26.91
make[1]: Leaving directory '/tmp/pw'
```

## log-bundle-ssr-plus.txt 尾部 30 行
```
sh /tmp/pw/merge-bundle.sh "/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-ssr-plus-1.0.0/.pkgdir/proxy-bundle-ssr-plus" "/tmp/pw/build_dir/target-aarch64_cortex-a53_musl" luci-app-ssr-plus luci-i18n-ssr-plus-zh-cn xray-core shadowsocksr-libev-ssr-check shadowsocksr-libev-ssr-local shadowsocksr-libev-ssr-nat shadowsocksr-libev-ssr-redir shadowsocksr-libev-ssr-server chinadns-ng dns2socks microsocks simple-obfs-client ipt2socks v2ray-geoip geoview dns2tcp tcping lyaml
合并 18 个包到整合包根目录
  + luci-app-ssr-plus (81 个文件 ← luci-app-ssr-plus/ipkg-all/luci-app-ssr-plus)
  + luci-i18n-ssr-plus-zh-cn (3 个文件 ← luci-app-ssr-plus/ipkg-all/luci-i18n-ssr-plus-zh-cn)
  + xray-core (8 个文件 ← Xray-core-26.11.9/ipkg-aarch64_cortex-a53/xray-core)
  - shadowsocksr-libev-ssr-check 没有编译产物，跳过
  - shadowsocksr-libev-ssr-local 没有编译产物，跳过
  - shadowsocksr-libev-ssr-nat 没有编译产物，跳过
  - shadowsocksr-libev-ssr-redir 没有编译产物，跳过
  - shadowsocksr-libev-ssr-server 没有编译产物，跳过
  + chinadns-ng (2 个文件 ← chinadns-ng-2025.08.09/ipkg-aarch64_cortex-a53/chinadns-ng)
  + dns2socks (2 个文件 ← dns2socks-2.1/ipkg-aarch64_cortex-a53/dns2socks)
  + microsocks (7 个文件 ← microsocks-1.0.5/ipkg-aarch64_cortex-a53/microsocks)
  + simple-obfs-client (2 个文件 ← simple-obfs-0.0.5/ipkg-aarch64_cortex-a53/simple-obfs-client)
  + ipt2socks (2 个文件 ← ipt2socks-1.1.4/ipkg-aarch64_cortex-a53/ipt2socks)
  + v2ray-geoip (2 个文件 ← v2ray-geodata/ipkg-all/v2ray-geoip)
  + geoview (2 个文件 ← geoview-0.2.9/ipkg-aarch64_cortex-a53/geoview)
  + dns2tcp (2 个文件 ← dns2tcp-1.1.2/ipkg-aarch64_cortex-a53/dns2tcp)
  + tcping (2 个文件 ← tcping-2020.07.04~db910183/ipkg-aarch64_cortex-a53/tcping)
  + lyaml (6 个文件 ← lyaml-6.2.7/ipkg-aarch64_cortex-a53/lyaml)
bundle: 缺以下包，本 apk 不含它们: shadowsocksr-libev-ssr-check shadowsocksr-libev-ssr-local shadowsocksr-libev-ssr-nat shadowsocksr-libev-ssr-redir shadowsocksr-libev-ssr-server
合并完成，包根文件数：101
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-ssr-plus-1.0.0/.pkgdir/proxy-bundle-ssr-plus.installed
mkdir -p /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/root-airoha/stamp
SHELL= flock /tmp/pw/tmp/.root-copy.flock -c 'cp -fpR /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-ssr-plus-1.0.0/.pkgdir/proxy-bundle-ssr-plus/. /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/root-airoha/'
touch /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/root-airoha/stamp/.proxy-bundle-ssr-plus_installed
echo "proxy-bundle-ssr-plus" >> /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/pkginfo/proxy-bundle-ssr-plus.default.install
make[2]: Leaving directory '/tmp/pw/package/proxy-bundle-ssr-plus'
time: package/proxy-bundle-ssr-plus/compile#14.92#1.79#16.65
make[1]: Leaving directory '/tmp/pw'
```

## log-defconfig-prune.txt 尾部 30 行
```

WARNING: Makefile 'package/feeds/small/luci-app-ssr-plus/Makefile' has a dependency on 'kcptun-client', which does not exist
WARNING: Makefile 'package/feeds/video/qt6quick/Makefile' has a dependency on 'qt6base-gui', which does not exist
WARNING: Makefile 'package/feeds/video/qt6quick/Makefile' has a dependency on 'qt6base-opengl', which does not exist
WARNING: Makefile 'package/feeds/video/qt6quick/Makefile' has a dependency on 'qt6base-test', which does not exist
WARNING: Makefile 'package/feeds/video/qt6quick/Makefile' has a dependency on 'qt6base-widgets', which does not exist
WARNING: Makefile 'package/feeds/video/qt6quick/Makefile' has a dependency on 'qt6base-network', which does not exist
WARNING: Makefile 'package/feeds/video/qt6quick/Makefile' has a dependency on 'qt6base-core', which does not exist
WARNING: Makefile 'package/feeds/video/qt6quick/Makefile' has a dependency on 'qt6base-network', which does not exist
WARNING: Makefile 'package/feeds/video/qt6quick/Makefile' has a dependency on 'qt6base-widgets', which does not exist
WARNING: Makefile 'package/feeds/video/qt6svg/Makefile' has a dependency on 'qt6base-gui', which does not exist
WARNING: Makefile 'package/feeds/video/qt6svg/Makefile' has a dependency on 'qt6base-widgets', which does not exist
WARNING: Makefile 'package/feeds/small/trojan-plus/Makefile' has a dependency on 'boost-system', which does not exist
feeds/video/frameworks/qt5/qt5base/Config.in:18:error: recursive dependency detected!
feeds/video/frameworks/qt5/qt5base/Config.in:18:	choice <choice> contains symbol PACKAGE_qt5base-gui
tmp/.config-package.in:164175:	symbol PACKAGE_qt5base-gui depends on BUILD_qt5base-gui_OPENGL_OPENGLES2
feeds/video/frameworks/qt5/qt5base/Config.in:23:	symbol BUILD_qt5base-gui_OPENGL_OPENGLES2 is part of choice <choice>
For a resolution refer to Documentation/kbuild/kconfig-language.rst
subsection "Kconfig recursive dependency limitations"

#
# configuration written to .config
#
```

## log-dep-chinadns-ng.txt 尾部 30 行
```
make[2]: Entering directory '/tmp/pw/scripts/config'
make[2]: 'conf' is up to date.
make[2]: Leaving directory '/tmp/pw/scripts/config'
 make[1] package/feeds/packages/chinadns-ng/compile
 make[2] -C package/utils/lua host-compile
 make[2] -C package/system/apk host-compile
 make[2] -C package/libs/toolchain compile
 make[2] -C feeds/packages/net/chinadns-ng compile
```

## log-dep-dns2socks.txt 尾部 30 行
```
make[2]: Entering directory '/tmp/pw/scripts/config'
make[2]: 'conf' is up to date.
make[2]: Leaving directory '/tmp/pw/scripts/config'
 make[1] package/feeds/packages/dns2socks/compile
 make[2] -C package/utils/lua host-compile
 make[2] -C package/system/apk host-compile
 make[2] -C package/libs/toolchain compile
 make[2] -C feeds/packages/net/dns2socks compile
```

## log-dep-dns2tcp.txt 尾部 30 行
```
make[2]: Entering directory '/tmp/pw/scripts/config'
make[2]: 'conf' is up to date.
make[2]: Leaving directory '/tmp/pw/scripts/config'
 make[1] package/feeds/packages/dns2tcp/compile
 make[2] -C package/utils/lua host-compile
 make[2] -C package/system/apk host-compile
 make[2] -C package/libs/toolchain compile
 make[2] -C feeds/packages/net/dns2tcp compile
```

## log-dep-geoview.txt 尾部 30 行
```
make[2]: Entering directory '/tmp/pw/scripts/config'
make[2]: 'conf' is up to date.
make[2]: Leaving directory '/tmp/pw/scripts/config'
 make[1] package/feeds/packages/geoview/compile
 make[2] -C feeds/packages/lang/golang/golang-bootstrap host-compile
 make[2] -C package/utils/lua host-compile
 make[2] -C package/system/apk host-compile
 make[2] -C package/libs/toolchain compile
 make[2] -C feeds/packages/lang/golang/golang1.27 host-compile
 make[2] -C feeds/packages/lang/golang/golang host-compile
 make[2] -C feeds/packages/net/geoview compile
```

## log-dep-haproxy.txt 尾部 30 行
```
make[2]: Entering directory '/tmp/pw/scripts/config'
make[2]: 'conf' is up to date.
make[2]: Leaving directory '/tmp/pw/scripts/config'
 make[1] package/feeds/packages/haproxy/compile
 make[2] -C package/libs/ncurses host-compile
 make[2] -C package/utils/lua host-compile
 make[2] -C package/system/apk host-compile
 make[2] -C package/libs/toolchain compile
 make[2] -C feeds/packages/lang/lua/lua5.4 compile
 make[2] -C package/libs/libtool compile
 make[2] -C package/libs/zlib compile
 make[2] -C package/libs/openssl compile
 make[2] -C package/libs/ncurses compile
 make[2] -C package/libs/pcre2 compile
 make[2] -C package/libs/readline compile
 make[2] -C feeds/packages/net/haproxy compile
```

## log-dep-ipt2socks.txt 尾部 30 行
```
make[2]: Entering directory '/tmp/pw/scripts/config'
make[2]: 'conf' is up to date.
make[2]: Leaving directory '/tmp/pw/scripts/config'
 make[1] package/feeds/packages/ipt2socks/compile
 make[2] -C package/utils/lua host-compile
 make[2] -C package/system/apk host-compile
 make[2] -C package/libs/toolchain compile
 make[2] -C feeds/packages/net/ipt2socks compile
```

## log-dep-libcronet.txt 尾部 30 行
```
make[2]: Entering directory '/tmp/pw/scripts/config'
make[2]: 'conf' is up to date.
make[2]: Leaving directory '/tmp/pw/scripts/config'
 make[1] package/feeds/packages/libcronet/compile
 make[2] -C feeds/packages/devel/gn host-compile
 make[2] -C package/utils/lua host-compile
 make[2] -C package/system/apk host-compile
 make[2] -C package/libs/toolchain compile
 make[2] -C feeds/packages/libs/libcronet compile
```

## log-dep-luci-i18n-homeproxy-zh-cn.txt 尾部 30 行
```
 make[2] -C package/libs/libjson-c compile
 make[2] -C package/libs/libmd compile
 make[2] -C package/libs/libnl-tiny compile
 make[2] -C package/libs/zlib compile
 make[2] -C feeds/packages/libs/c-ares compile
 make[2] -C package/libs/gmp compile
 make[2] -C package/libs/libunistring compile
 make[2] -C package/system/ca-certificates compile
 make[2] -C feeds/packages/libs/nghttp2 compile
 make[2] -C package/libs/openssl compile
 make[2] -C feeds/packages/libs/libev compile
 make[2] -C package/network/utils/resolveip compile
 make[2] -C package/libs/libubox compile
 make[2] -C package/libs/nettle compile
 make[2] -C feeds/packages/libs/libidn2 compile
 make[2] -C package/utils/jsonfilter compile
 make[2] -C package/system/ubus compile
 make[2] -C package/system/uci compile
 make[2] -C feeds/packages/libs/gnutls compile
 make[2] -C package/utils/ucode compile
 make[2] -C package/network/utils/iwinfo compile
 make[2] -C feeds/packages/net/cgi-io compile
 make[2] -C feeds/packages/net/curl compile
 make[2] -C feeds/luci/contrib/package/lucihttp compile
 make[2] -C package/system/rpcd compile
 make[2] -C feeds/luci/contrib/package/ucode-mod-html compile
 make[2] -C feeds/luci/libs/rpcd-mod-luci compile
 make[2] -C feeds/luci/modules/luci-base compile
 make[2] -C feeds/packages/net/https-dns-proxy compile
 make[2] -C feeds/luci/applications/luci-app-https-dns-proxy compile
```

## log-dep-luci-i18n-passwall-zh-cn.txt 尾部 30 行
```
 make[2] -C package/libs/pcre2 compile
 make[2] -C package/libs/ncurses compile
 make[2] -C package/libs/elfutils compile
 make[2] -C package/libs/libnftnl compile
 make[2] -C package/system/ubus compile
 make[2] -C package/system/uci compile
 make[2] -C package/libs/libselinux compile
 make[2] -C package/utils/util-linux compile
 make[2] -C package/libs/libbpf compile
 make[2] -C package/utils/ucode compile
 make[2] -C package/network/utils/iwinfo compile
 make[2] -C feeds/packages/net/cgi-io compile
 make[2] -C package/network/services/odhcpd compile
 make[2] -C package/utils/mtd-utils compile
 make[2] -C feeds/luci/contrib/package/lucihttp compile
 make[2] -C package/system/rpcd compile
 make[2] -C feeds/luci/contrib/package/ucode-mod-html compile
 make[2] -C package/libs/udebug compile
 make[2] -C feeds/luci/libs/rpcd-mod-luci compile
 make[2] -C package/system/ubox compile
 make[2] -C feeds/luci/modules/luci-base compile
 make[2] -C package/system/fstools compile
 make[2] -C package/system/procd compile
 make[2] -C package/system/hardware-support compile
 make[2] -C package/kernel/linux compile
 make[2] -C package/network/utils/iptables compile
 make[2] -C package/network/utils/nftables compile
 make[2] -C package/network/utils/iproute2 compile
 make[2] -C feeds/packages/net/pbr compile
 make[2] -C feeds/luci/applications/luci-app-pbr compile
```

## log-dep-luci-i18n-ssr-plus-zh-cn.txt 尾部 30 行
```
make[2]: Entering directory '/tmp/pw/scripts/config'
make[2]: 'conf' is up to date.
make[2]: Leaving directory '/tmp/pw/scripts/config'
 make[1] package/feeds/small/mihomo/compile
 make[2] -C feeds/packages/lang/golang/golang-bootstrap host-compile
 make[2] -C package/utils/lua host-compile
 make[2] -C package/system/apk host-compile
 make[2] -C package/libs/toolchain compile
 make[2] -C feeds/packages/lang/golang/golang1.27 host-compile
 make[2] -C feeds/packages/lang/golang/golang host-compile
 make[2] -C feeds/small/mihomo compile
```

## log-dep-lyaml.txt 尾部 30 行
```
make[2]: Entering directory '/tmp/pw/scripts/config'
make[2]: 'conf' is up to date.
make[2]: Leaving directory '/tmp/pw/scripts/config'
 make[1] package/feeds/packages/lyaml/compile
 make[2] -C package/utils/lua host-compile
 make[2] -C feeds/packages/lang/lua/luarocks host-compile
 make[2] -C package/system/apk host-compile
 make[2] -C package/libs/toolchain compile
 make[2] -C feeds/packages/libs/yaml compile
 make[2] -C package/utils/lua compile
 make[2] -C feeds/packages/lang/lua/lyaml compile
```

## log-dep-microsocks.txt 尾部 30 行
```
make[2]: Entering directory '/tmp/pw/scripts/config'
make[2]: 'conf' is up to date.
make[2]: Leaving directory '/tmp/pw/scripts/config'
 make[1] package/feeds/packages/microsocks/compile
 make[2] -C package/utils/lua host-compile
 make[2] -C package/system/apk host-compile
 make[2] -C package/libs/toolchain compile
 make[2] -C feeds/packages/net/microsocks compile
```

## log-dep-mihomo.txt 尾部 30 行
```
make[2]: Entering directory '/tmp/pw/scripts/config'
make[2]: 'conf' is up to date.
make[2]: Leaving directory '/tmp/pw/scripts/config'
 make[1] package/feeds/small/mihomo/compile
 make[2] -C feeds/packages/lang/golang/golang-bootstrap host-compile
 make[2] -C package/utils/lua host-compile
 make[2] -C package/system/apk host-compile
 make[2] -C package/libs/toolchain compile
 make[2] -C feeds/packages/lang/golang/golang1.27 host-compile
 make[2] -C feeds/packages/lang/golang/golang host-compile
 make[2] -C feeds/small/mihomo compile
```

## log-dep-nikki.txt 尾部 30 行
```
 make[2] -C package/libs/nettle compile
 make[2] -C feeds/packages/libs/libidn2 compile
 make[2] -C feeds/packages/lang/golang/golang host-compile
 make[2] -C package/libs/libubox compile
 make[2] -C package/libs/libselinux compile
 make[2] -C package/utils/util-linux compile
 make[2] -C package/libs/libnftnl compile
 make[2] -C package/libs/elfutils compile
 make[2] -C feeds/small/mihomo compile
 make[2] -C feeds/packages/libs/gnutls compile
 make[2] -C feeds/packages/utils/yq compile
 make[2] -C package/system/ubus compile
 make[2] -C package/system/uci compile
 make[2] -C package/utils/mtd-utils compile
 make[2] -C package/libs/libbpf compile
 make[2] -C feeds/packages/net/curl compile
 make[2] -C package/utils/ucode compile
 make[2] -C package/network/services/odhcpd compile
 make[2] -C package/libs/udebug compile
 make[2] -C package/system/ubox compile
 make[2] -C package/system/fstools compile
 make[2] -C package/system/procd compile
 make[2] -C package/system/hardware-support compile
 make[2] -C package/kernel/linux compile
 make[2] -C package/network/utils/fullconenat-nft compile
 make[2] -C package/network/utils/nftables compile
 make[2] -C package/network/utils/iptables compile
 make[2] -C package/network/config/firewall4 compile
 make[2] -C package/network/utils/iproute2 compile
 make[2] -C feeds/small/nikki compile
```

## log-dep-shadowsocksr-libev-ssr-server.txt 尾部 30 行
```
make[2]: Entering directory '/tmp/pw/scripts/config'
make[2]: 'conf' is up to date.
make[2]: Leaving directory '/tmp/pw/scripts/config'
 make[1] package/feeds/small/ssocks/compile
 make[2] -C package/utils/lua host-compile
 make[2] -C package/system/apk host-compile
 make[2] -C package/libs/toolchain compile
 make[2] -C package/libs/openssl compile
 make[2] -C feeds/small/ssocks compile
```

## log-dep-sing-box.txt 尾部 30 行
```
 make[2] -C package/firmware/linux-firmware compile
 make[2] -C package/libs/libjson-c compile
 make[2] -C package/utils/lua compile
 make[2] -C package/libs/libsepol compile
 make[2] -C package/libs/zlib compile
 make[2] -C package/libs/musl-fts compile
 make[2] -C package/libs/libffi compile
 make[2] -C package/libs/libmd compile
 make[2] -C package/libs/libnl-tiny compile
 make[2] -C package/libs/ncurses compile
 make[2] -C package/system/ca-certificates compile
 make[2] -C feeds/packages/libs/libcronet compile
 make[2] -C feeds/packages/lang/golang/golang1.27 host-compile
 make[2] -C package/libs/libubox compile
 make[2] -C package/libs/pcre2 compile
 make[2] -C package/utils/util-linux compile
 make[2] -C feeds/packages/lang/golang/golang host-compile
 make[2] -C package/system/ubus compile
 make[2] -C package/system/uci compile
 make[2] -C package/libs/libselinux compile
 make[2] -C package/utils/mtd-utils compile
 make[2] -C package/utils/ucode compile
 make[2] -C package/network/services/odhcpd compile
 make[2] -C package/libs/udebug compile
 make[2] -C package/system/ubox compile
 make[2] -C package/system/fstools compile
 make[2] -C package/system/procd compile
 make[2] -C package/system/hardware-support compile
 make[2] -C package/kernel/linux compile
 make[2] -C feeds/packages/net/sing-box compile
```

## log-dep-smartdns.txt 尾部 30 行
```
make[2]: Entering directory '/tmp/pw/scripts/config'
make[2]: 'conf' is up to date.
make[2]: Leaving directory '/tmp/pw/scripts/config'
 make[1] package/feeds/packages/smartdns/compile
 make[2] -C package/utils/lua host-compile
 make[2] -C package/system/apk host-compile
 make[2] -C package/libs/toolchain compile
 make[2] -C package/libs/openssl compile
 make[2] -C feeds/packages/net/smartdns compile
```

## log-dep-tcping.txt 尾部 30 行
```
make[2]: Entering directory '/tmp/pw/scripts/config'
make[2]: 'conf' is up to date.
make[2]: Leaving directory '/tmp/pw/scripts/config'
 make[1] package/feeds/packages/tcping/compile
 make[2] -C package/utils/lua host-compile
 make[2] -C package/system/apk host-compile
 make[2] -C package/libs/toolchain compile
 make[2] -C feeds/packages/net/tcping compile
```

## log-dep-v2ray-plugin.txt 尾部 30 行
```
make[2]: Entering directory '/tmp/pw/scripts/config'
make[2]: 'conf' is up to date.
make[2]: Leaving directory '/tmp/pw/scripts/config'
 make[1] package/feeds/packages/v2ray-plugin/compile
 make[2] -C feeds/packages/lang/golang/golang-bootstrap host-compile
 make[2] -C package/utils/lua host-compile
 make[2] -C package/system/apk host-compile
 make[2] -C package/libs/toolchain compile
 make[2] -C package/system/ca-certificates compile
 make[2] -C feeds/packages/lang/golang/golang1.27 host-compile
 make[2] -C feeds/packages/lang/golang/golang host-compile
 make[2] -C feeds/packages/net/v2ray-plugin compile
```

## log-dep-xray-core.txt 尾部 30 行
```
make[2]: Entering directory '/tmp/pw/scripts/config'
make[2]: 'conf' is up to date.
make[2]: Leaving directory '/tmp/pw/scripts/config'
 make[1] package/feeds/packages/xray-core/compile
 make[2] -C feeds/packages/lang/golang/golang-bootstrap host-compile
 make[2] -C package/utils/lua host-compile
 make[2] -C package/system/apk host-compile
 make[2] -C package/libs/toolchain compile
 make[2] -C package/system/ca-certificates compile
 make[2] -C feeds/packages/lang/golang/golang1.27 host-compile
 make[2] -C feeds/packages/lang/golang/golang host-compile
 make[2] -C feeds/packages/net/xray-core compile
```

## log-luci-app-homeproxy.txt 尾部 30 行
```
 make[2] -C package/libs/libmd compile
 make[2] -C package/libs/libnl-tiny compile
 make[2] -C package/libs/ncurses compile
 make[2] -C package/libs/jansson compile
 make[2] -C package/libs/libmnl compile
 make[2] -C feeds/packages/lang/golang/golang1.27 host-compile
 make[2] -C package/system/ca-certificates compile
 make[2] -C feeds/packages/libs/libcronet compile
 make[2] -C package/libs/libubox compile
 make[2] -C package/libs/pcre2 compile
 make[2] -C package/utils/util-linux compile
 make[2] -C package/libs/libnftnl compile
 make[2] -C feeds/packages/lang/golang/golang host-compile
 make[2] -C package/libs/libselinux compile
 make[2] -C package/system/ubus compile
 make[2] -C package/system/uci compile
 make[2] -C package/utils/mtd-utils compile
 make[2] -C package/utils/ucode compile
 make[2] -C package/network/services/odhcpd compile
 make[2] -C package/libs/udebug compile
 make[2] -C package/system/ubox compile
 make[2] -C package/system/fstools compile
 make[2] -C package/system/procd compile
 make[2] -C package/system/hardware-support compile
 make[2] -C package/kernel/linux compile
 make[2] -C package/network/utils/fullconenat-nft compile
 make[2] -C package/network/utils/nftables compile
 make[2] -C feeds/packages/net/sing-box compile
 make[2] -C package/network/config/firewall4 compile
 make[2] -C feeds/luci/applications/luci-app-homeproxy compile
```

## log-luci-app-nikki.txt 尾部 30 行
```
 make[2] -C package/libs/libnftnl compile
 make[2] -C package/libs/elfutils compile
 make[2] -C package/system/ubus compile
 make[2] -C package/system/uci compile
 make[2] -C feeds/packages/libs/gnutls compile
 make[2] -C package/utils/mtd-utils compile
 make[2] -C package/libs/libbpf compile
 make[2] -C package/utils/ucode compile
 make[2] -C package/network/utils/iwinfo compile
 make[2] -C feeds/packages/net/cgi-io compile
 make[2] -C feeds/packages/net/curl compile
 make[2] -C package/libs/udebug compile
 make[2] -C package/network/services/odhcpd compile
 make[2] -C feeds/luci/contrib/package/lucihttp compile
 make[2] -C package/system/rpcd compile
 make[2] -C feeds/luci/contrib/package/ucode-mod-html compile
 make[2] -C package/system/ubox compile
 make[2] -C feeds/luci/libs/rpcd-mod-luci compile
 make[2] -C package/system/fstools compile
 make[2] -C feeds/luci/modules/luci-base compile
 make[2] -C package/system/procd compile
 make[2] -C package/system/hardware-support compile
 make[2] -C package/kernel/linux compile
 make[2] -C package/network/utils/fullconenat-nft compile
 make[2] -C package/network/utils/nftables compile
 make[2] -C package/network/utils/iptables compile
 make[2] -C package/network/utils/iproute2 compile
 make[2] -C package/network/config/firewall4 compile
 make[2] -C feeds/small/nikki compile
 make[2] -C feeds/small/luci-app-nikki compile
```

## log-luci-app-openclash.txt 尾部 30 行
```
 make[2] -C package/network/utils/iwinfo compile
 make[2] -C feeds/luci/contrib/package/ucode-mod-html compile
 make[2] -C feeds/luci/contrib/package/ucode-mod-lua compile
 make[2] -C package/libs/readline compile
 make[2] -C feeds/packages/libs/gnutls compile
 make[2] -C package/libs/udebug compile
 make[2] -C package/utils/mtd-utils compile
 make[2] -C package/libs/libbpf compile
 make[2] -C feeds/luci/contrib/package/lucihttp compile
 make[2] -C package/system/rpcd compile
 make[2] -C feeds/luci/libs/luci-lib-base compile
 make[2] -C feeds/packages/utils/bash compile
 make[2] -C feeds/packages/net/curl compile
 make[2] -C feeds/packages/lang/ruby host-compile
 make[2] -C package/system/ubox compile
 make[2] -C feeds/luci/libs/rpcd-mod-luci compile
 make[2] -C package/system/fstools compile
 make[2] -C feeds/luci/modules/luci-base compile
 make[2] -C package/system/procd compile
 make[2] -C feeds/luci/modules/luci-lua-runtime compile
 make[2] -C package/system/hardware-support compile
 make[2] -C feeds/luci/modules/luci-compat compile
 make[2] -C package/kernel/linux compile
 make[2] -C package/network/utils/nftables compile
 make[2] -C package/network/utils/iptables compile
 make[2] -C package/libs/libnetfilter-conntrack compile
 make[2] -C package/network/utils/iproute2 compile
 make[2] -C package/network/services/dnsmasq compile
 make[2] -C feeds/packages/lang/ruby compile
 make[2] -C feeds/luci/applications/luci-app-openclash compile
```

## log-luci-app-passwall.txt 尾部 30 行
```
 make[2] -C feeds/packages/lang/golang/golang1.27 host-compile
 make[2] -C feeds/packages/net/smartdns compile
 make[2] -C feeds/luci/contrib/package/lucihttp compile
 make[2] -C package/system/rpcd compile
 make[2] -C feeds/luci/contrib/package/ucode-mod-html compile
 make[2] -C feeds/luci/libs/luci-lib-base compile
 make[2] -C feeds/luci/contrib/package/ucode-mod-lua compile
 make[2] -C feeds/packages/utils/coreutils compile
 make[2] -C package/system/ubox compile
 make[2] -C package/utils/mtd-utils compile
 make[2] -C package/libs/libbpf compile
 make[2] -C feeds/packages/net/haproxy compile
 make[2] -C feeds/packages/lang/golang/golang host-compile
 make[2] -C feeds/luci/libs/rpcd-mod-luci compile
 make[2] -C package/system/fstools compile
 make[2] -C feeds/packages/net/geoview compile
 make[2] -C feeds/packages/net/v2ray-plugin compile
 make[2] -C feeds/packages/net/xray-core compile
 make[2] -C feeds/luci/modules/luci-base compile
 make[2] -C feeds/packages/libs/gnutls compile
 make[2] -C package/system/procd compile
 make[2] -C feeds/luci/modules/luci-lua-runtime compile
 make[2] -C package/system/hardware-support compile
 make[2] -C feeds/luci/modules/luci-compat compile
 make[2] -C package/kernel/linux compile
 make[2] -C package/network/utils/iptables compile
 make[2] -C package/network/utils/iproute2 compile
 make[2] -C feeds/packages/net/curl compile
 make[2] -C feeds/packages/net/sing-box compile
 make[2] -C feeds/luci/applications/luci-app-passwall compile
```

## log-luci-app-passwall2.txt 尾部 30 行
```
 make[2] -C package/system/ubus compile
 make[2] -C package/system/uci compile
 make[2] -C feeds/packages/utils/coreutils compile
 make[2] -C feeds/packages/libs/gnutls compile
 make[2] -C feeds/packages/net/geoview compile
 make[2] -C package/network/services/odhcpd compile
 make[2] -C package/utils/mtd-utils compile
 make[2] -C package/libs/libbpf compile
 make[2] -C package/utils/ucode compile
 make[2] -C package/network/utils/iwinfo compile
 make[2] -C feeds/packages/net/cgi-io compile
 make[2] -C feeds/packages/net/curl compile
 make[2] -C package/libs/udebug compile
 make[2] -C feeds/luci/contrib/package/lucihttp compile
 make[2] -C package/system/rpcd compile
 make[2] -C feeds/luci/contrib/package/ucode-mod-html compile
 make[2] -C feeds/luci/libs/luci-lib-base compile
 make[2] -C feeds/luci/contrib/package/ucode-mod-lua compile
 make[2] -C package/system/ubox compile
 make[2] -C feeds/luci/libs/rpcd-mod-luci compile
 make[2] -C package/system/fstools compile
 make[2] -C feeds/luci/modules/luci-base compile
 make[2] -C package/system/procd compile
 make[2] -C package/system/hardware-support compile
 make[2] -C package/kernel/linux compile
 make[2] -C package/network/utils/iptables compile
 make[2] -C package/network/utils/iproute2 compile
 make[2] -C feeds/luci/modules/luci-lua-runtime compile
 make[2] -C feeds/luci/modules/luci-compat compile
 make[2] -C feeds/small/luci-app-passwall2 compile
```

## log-luci-app-ssr-plus.txt 尾部 30 行
```
 make[2] -C package/libs/udebug compile
 make[2] -C package/libs/libbpf compile
 make[2] -C feeds/luci/contrib/package/lucihttp compile
 make[2] -C package/system/rpcd compile
 make[2] -C feeds/luci/libs/luci-lib-base compile
 make[2] -C package/system/ubox compile
 make[2] -C feeds/luci/libs/rpcd-mod-luci compile
 make[2] -C package/system/fstools compile
 make[2] -C feeds/luci/modules/luci-base compile
 make[2] -C package/system/procd compile
 make[2] -C feeds/luci/modules/luci-lua-runtime compile
 make[2] -C package/system/hardware-support compile
 make[2] -C feeds/luci/modules/luci-compat compile
 make[2] -C package/kernel/linux compile
 make[2] -C package/libs/libnetfilter-conntrack compile
 make[2] -C package/network/utils/nftables compile
 make[2] -C package/network/utils/iptables compile
 make[2] -C package/network/services/dnsmasq compile
 make[2] -C package/network/utils/iproute2 compile
 make[2] -C feeds/packages/utils/bluez compile
 make[2] -C feeds/packages/lang/python/python-flit-core host-compile
 make[2] -C feeds/packages/lang/python/python-installer host-compile
 make[2] -C feeds/packages/lang/python/python-packaging host-compile
 make[2] -C feeds/packages/lang/python/python-pyproject-hooks host-compile
 make[2] -C feeds/packages/lang/python/python-build host-compile
 make[2] -C feeds/packages/lang/python/python-wheel host-compile
 make[2] -C feeds/packages/lang/python/python-setuptools host-compile
 make[2] -C feeds/packages/lang/python/python3 compile
 make[2] -C feeds/packages/net/nmap compile
 make[2] -C feeds/small/luci-app-ssr-plus compile
```
