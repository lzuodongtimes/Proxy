# 最近一轮构建诊断

| 项 | 值 |
| --- | --- |
| job 结论 | success |
| 触发 | push / main |
| 提交 | 5f51b475 |
| 时间(UTC) | 2026-12-25T08:36:53Z |

## 磁盘
```
Filesystem      Size  Used Avail Use% Mounted on
/dev/root       145G   45G  100G  31% /
/dev/root       145G   45G  100G  31% /

17G	/tmp/pw/build_dir
2.1G	/tmp/pw/staging_dir
103M	/tmp/pw/bin
3.1G	/tmp/pw/dl
```

## 失败/跳过清单
```
```

## 整合包结果
```
total 330M
-rw-r--r-- 1 runner runner  47M Dec 25 16:36 proxy-bundle-homeproxy-1.0.0-r1.apk
-rw-r--r-- 1 runner runner  36M Dec 25 16:36 proxy-bundle-nikki-1.0.0-r1.apk
-rw-r--r-- 1 runner runner  49M Dec 25 16:36 proxy-bundle-openclash-1.0.0-r1.apk
-rw-r--r-- 1 runner runner 101M Dec 25 16:35 proxy-bundle-passwall-1.0.0-r1.apk
-rw-r--r-- 1 runner runner 100M Dec 25 16:35 proxy-bundle-passwall2-1.0.0-r1.apk
```

## log-defconfig-prune.txt 尾部 30 行
```
feeds/video/frameworks/qt5/qt5base/Config.in:18:error: recursive dependency detected!
feeds/video/frameworks/qt5/qt5base/Config.in:18:	choice <choice> contains symbol PACKAGE_qt5base-gui
tmp/.config-package.in:164820:	symbol PACKAGE_qt5base-gui depends on BUILD_qt5base-gui_OPENGL_OPENGLES2
feeds/video/frameworks/qt5/qt5base/Config.in:23:	symbol BUILD_qt5base-gui_OPENGL_OPENGLES2 is part of choice <choice>
For a resolution refer to Documentation/kbuild/kconfig-language.rst
subsection "Kconfig recursive dependency limitations"

tmp/.config-package.in:143419:error: recursive dependency detected!
tmp/.config-package.in:143419:	symbol PACKAGE_mihomo-alpha depends on PACKAGE_mihomo-meta
tmp/.config-package.in:143433:	symbol PACKAGE_mihomo-meta depends on PACKAGE_mihomo-alpha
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
 make[2] -C package/utils/lua host-compile
 make[2] -C package/libs/ncurses host-compile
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
 make[2] -C package/utils/lua host-compile
 make[2] -C feeds/packages/devel/gn host-compile
 make[2] -C package/system/apk host-compile
 make[2] -C package/libs/toolchain compile
 make[2] -C feeds/packages/libs/libcronet compile
```

## log-dep-luci-i18n-homeproxy-zh-cn.txt 尾部 30 行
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
 make[2] -C feeds/packages/net/sing-box compile
 make[2] -C package/network/utils/nftables compile
 make[2] -C package/network/config/firewall4 compile
 make[2] -C feeds/luci/applications/luci-app-homeproxy compile
```

## log-dep-luci-i18n-nikki-zh-cn.txt 尾部 30 行
```
 make[2] -C package/libs/elfutils compile
 make[2] -C package/system/ubus compile
 make[2] -C package/system/uci compile
 make[2] -C feeds/packages/libs/gnutls compile
 make[2] -C package/utils/mtd-utils compile
 make[2] -C package/libs/libbpf compile
 make[2] -C package/utils/ucode compile
 make[2] -C package/network/utils/iwinfo compile
 make[2] -C feeds/packages/net/cgi-io compile
 make[2] -C package/network/services/odhcpd compile
 make[2] -C feeds/luci/contrib/package/lucihttp compile
 make[2] -C feeds/luci/contrib/package/ucode-mod-html compile
 make[2] -C feeds/packages/net/curl compile
 make[2] -C package/libs/udebug compile
 make[2] -C package/system/rpcd compile
 make[2] -C package/system/ubox compile
 make[2] -C feeds/luci/libs/rpcd-mod-luci compile
 make[2] -C package/system/fstools compile
 make[2] -C feeds/luci/modules/luci-base compile
 make[2] -C package/system/procd compile
 make[2] -C package/system/hardware-support compile
 make[2] -C package/kernel/linux compile
 make[2] -C package/network/utils/fullconenat-nft compile
 make[2] -C package/network/utils/iptables compile
 make[2] -C package/network/utils/nftables compile
 make[2] -C package/network/utils/iproute2 compile
 make[2] -C feeds/nikki/mihomo-meta compile
 make[2] -C package/network/config/firewall4 compile
 make[2] -C feeds/nikki/nikki compile
 make[2] -C feeds/nikki/luci-app-nikki compile
```

## log-dep-luci-i18n-passwall-zh-cn.txt 尾部 30 行
```
 make[2] -C feeds/packages/utils/coreutils compile
 make[2] -C feeds/packages/net/curl compile
 make[2] -C package/utils/mtd-utils compile
 make[2] -C package/libs/libbpf compile
 make[2] -C feeds/packages/net/geoview compile
 make[2] -C feeds/packages/net/v2ray-plugin compile
 make[2] -C feeds/packages/net/xray-core compile
 make[2] -C package/utils/ucode compile
 make[2] -C package/network/utils/iwinfo compile
 make[2] -C feeds/packages/net/cgi-io compile
 make[2] -C package/network/services/odhcpd compile
 make[2] -C feeds/luci/contrib/package/lucihttp compile
 make[2] -C package/system/rpcd compile
 make[2] -C feeds/luci/contrib/package/ucode-mod-html compile
 make[2] -C feeds/luci/contrib/package/ucode-mod-lua compile
 make[2] -C package/libs/udebug compile
 make[2] -C feeds/luci/libs/rpcd-mod-luci compile
 make[2] -C feeds/luci/libs/luci-lib-base compile
 make[2] -C package/system/ubox compile
 make[2] -C feeds/luci/modules/luci-base compile
 make[2] -C package/system/fstools compile
 make[2] -C package/system/procd compile
 make[2] -C package/system/hardware-support compile
 make[2] -C package/kernel/linux compile
 make[2] -C package/network/utils/iptables compile
 make[2] -C feeds/packages/net/sing-box compile
 make[2] -C package/network/utils/iproute2 compile
 make[2] -C feeds/luci/modules/luci-lua-runtime compile
 make[2] -C feeds/luci/modules/luci-compat compile
 make[2] -C feeds/luci/applications/luci-app-passwall compile
```

## log-dep-luci-i18n-passwall2-zh-cn.txt 尾部 30 行
```
 make[2] -C package/libs/libnftnl compile
 make[2] -C package/system/ubus compile
 make[2] -C package/system/uci compile
 make[2] -C feeds/packages/utils/coreutils compile
 make[2] -C feeds/packages/libs/gnutls compile
 make[2] -C package/utils/mtd-utils compile
 make[2] -C package/libs/libbpf compile
 make[2] -C package/utils/ucode compile
 make[2] -C package/network/utils/iwinfo compile
 make[2] -C feeds/packages/net/cgi-io compile
 make[2] -C feeds/packages/net/curl compile
 make[2] -C package/network/services/odhcpd compile
 make[2] -C feeds/luci/contrib/package/lucihttp compile
 make[2] -C package/system/rpcd compile
 make[2] -C feeds/luci/contrib/package/ucode-mod-html compile
 make[2] -C feeds/luci/contrib/package/ucode-mod-lua compile
 make[2] -C package/libs/udebug compile
 make[2] -C feeds/luci/libs/rpcd-mod-luci compile
 make[2] -C feeds/luci/libs/luci-lib-base compile
 make[2] -C package/system/ubox compile
 make[2] -C feeds/luci/modules/luci-base compile
 make[2] -C package/system/fstools compile
 make[2] -C package/system/procd compile
 make[2] -C package/system/hardware-support compile
 make[2] -C package/kernel/linux compile
 make[2] -C package/network/utils/iptables compile
 make[2] -C package/network/utils/iproute2 compile
 make[2] -C feeds/luci/modules/luci-lua-runtime compile
 make[2] -C feeds/luci/modules/luci-compat compile
 make[2] -C feeds/passwall2/luci-app-passwall2 compile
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

## log-dep-mihomo-meta.txt 尾部 30 行
```
 make[2] -C package/libs/libmd compile
 make[2] -C package/libs/libnl-tiny compile
 make[2] -C package/libs/ncurses compile
 make[2] -C package/utils/bzip2 compile
 make[2] -C package/libs/argp-standalone compile
 make[2] -C package/libs/libmnl compile
 make[2] -C package/system/ca-certificates compile
 make[2] -C feeds/packages/lang/golang/golang1.27 host-compile
 make[2] -C package/libs/libubox compile
 make[2] -C package/libs/pcre2 compile
 make[2] -C package/utils/util-linux compile
 make[2] -C package/libs/elfutils compile
 make[2] -C package/libs/libnftnl compile
 make[2] -C feeds/packages/lang/golang/golang host-compile
 make[2] -C package/libs/libselinux compile
 make[2] -C package/system/ubus compile
 make[2] -C package/system/uci compile
 make[2] -C package/utils/mtd-utils compile
 make[2] -C package/libs/libbpf compile
 make[2] -C package/utils/ucode compile
 make[2] -C package/network/services/odhcpd compile
 make[2] -C package/libs/udebug compile
 make[2] -C package/system/ubox compile
 make[2] -C package/system/fstools compile
 make[2] -C package/system/procd compile
 make[2] -C package/system/hardware-support compile
 make[2] -C package/kernel/linux compile
 make[2] -C package/network/utils/iptables compile
 make[2] -C package/network/utils/iproute2 compile
 make[2] -C feeds/nikki/mihomo-meta compile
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
 make[2] -C package/network/utils/iproute2 compile
 make[2] -C package/network/config/firewall4 compile
 make[2] -C feeds/nikki/mihomo-meta compile
 make[2] -C feeds/nikki/nikki compile
```

## log-dep-simple-obfs-client.txt 尾部 30 行
```
make[2]: Entering directory '/tmp/pw/scripts/config'
make[2]: 'conf' is up to date.
make[2]: Leaving directory '/tmp/pw/scripts/config'
 make[1] package/feeds/packages/simple-obfs/compile
 make[2] -C package/utils/lua host-compile
 make[2] -C package/system/apk host-compile
 make[2] -C package/libs/toolchain compile
 make[2] -C feeds/packages/libs/libev compile
 make[2] -C feeds/packages/net/simple-obfs compile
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

## log-dep-v2ray-geoip.txt 尾部 30 行
```
make[2]: Entering directory '/tmp/pw/scripts/config'
make[2]: 'conf' is up to date.
make[2]: Leaving directory '/tmp/pw/scripts/config'
 make[1] package/feeds/packages/v2ray-geodata/compile
 make[2] -C package/utils/lua host-compile
 make[2] -C package/system/apk host-compile
 make[2] -C package/libs/toolchain compile
 make[2] -C feeds/packages/net/v2ray-geodata compile
```

## log-dep-v2ray-geosite.txt 尾部 30 行
```
make[2]: Entering directory '/tmp/pw/scripts/config'
make[2]: 'conf' is up to date.
make[2]: Leaving directory '/tmp/pw/scripts/config'
 make[1] package/feeds/packages/v2ray-geodata/compile
 make[2] -C package/utils/lua host-compile
 make[2] -C package/system/apk host-compile
 make[2] -C package/libs/toolchain compile
 make[2] -C feeds/packages/net/v2ray-geodata compile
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
 make[2] -C package/utils/lua host-compile
 make[2] -C feeds/packages/lang/golang/golang-bootstrap host-compile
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
 make[2] -C package/network/services/odhcpd compile
 make[2] -C feeds/luci/contrib/package/lucihttp compile
 make[2] -C package/system/rpcd compile
 make[2] -C feeds/luci/contrib/package/ucode-mod-html compile
 make[2] -C package/libs/udebug compile
 make[2] -C package/system/ubox compile
 make[2] -C feeds/luci/libs/rpcd-mod-luci compile
 make[2] -C feeds/luci/modules/luci-base compile
 make[2] -C package/system/fstools compile
 make[2] -C package/system/procd compile
 make[2] -C package/system/hardware-support compile
 make[2] -C package/kernel/linux compile
 make[2] -C package/network/utils/fullconenat-nft compile
 make[2] -C package/network/utils/nftables compile
 make[2] -C package/network/utils/iptables compile
 make[2] -C package/network/utils/iproute2 compile
 make[2] -C feeds/nikki/mihomo-meta compile
 make[2] -C package/network/config/firewall4 compile
 make[2] -C feeds/nikki/nikki compile
 make[2] -C feeds/nikki/luci-app-nikki compile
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
 make[2] -C package/libs/libnftnl compile
 make[2] -C package/libs/readline compile
 make[2] -C feeds/packages/net/simple-obfs compile
 make[2] -C feeds/packages/lang/golang/golang host-compile
 make[2] -C feeds/packages/net/smartdns compile
 make[2] -C feeds/packages/net/geoview compile
 make[2] -C feeds/packages/net/v2ray-plugin compile
 make[2] -C feeds/packages/net/xray-core compile
 make[2] -C feeds/luci/contrib/package/lucihttp compile
 make[2] -C package/system/rpcd compile
 make[2] -C feeds/luci/libs/luci-lib-base compile
 make[2] -C feeds/packages/utils/coreutils compile
 make[2] -C package/system/ubox compile
 make[2] -C package/utils/mtd-utils compile
 make[2] -C package/libs/libbpf compile
 make[2] -C feeds/packages/net/haproxy compile
 make[2] -C feeds/luci/libs/rpcd-mod-luci compile
 make[2] -C package/system/fstools compile
 make[2] -C feeds/luci/modules/luci-base compile
 make[2] -C package/system/procd compile
 make[2] -C feeds/luci/modules/luci-lua-runtime compile
 make[2] -C package/system/hardware-support compile
 make[2] -C feeds/luci/modules/luci-compat compile
 make[2] -C package/kernel/linux compile
 make[2] -C feeds/packages/libs/gnutls compile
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
 make[2] -C feeds/luci/contrib/package/ucode-mod-lua compile
 make[2] -C package/system/ubox compile
 make[2] -C feeds/luci/libs/rpcd-mod-luci compile
 make[2] -C feeds/luci/libs/luci-lib-base compile
 make[2] -C feeds/luci/modules/luci-base compile
 make[2] -C package/system/fstools compile
 make[2] -C package/system/procd compile
 make[2] -C package/system/hardware-support compile
 make[2] -C package/kernel/linux compile
 make[2] -C package/network/utils/iptables compile
 make[2] -C package/network/utils/iproute2 compile
 make[2] -C feeds/luci/modules/luci-lua-runtime compile
 make[2] -C feeds/luci/modules/luci-compat compile
 make[2] -C feeds/passwall2/luci-app-passwall2 compile
```
