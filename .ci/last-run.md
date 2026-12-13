# 最近一轮构建诊断

| 项 | 值 |
| --- | --- |
| job 结论 | success |
| 触发 | workflow_dispatch / main |
| 提交 | e4953299 |
| 时间(UTC) | 2026-12-13T20:09:42Z |

## 磁盘
```
Filesystem      Size  Used Avail Use% Mounted on
/dev/root        72G   54G   19G  75% /
/dev/root        72G   54G   19G  75% /

26G	/tmp/pw/build_dir
2.6G	/tmp/pw/staging_dir
121M	/tmp/pw/bin
3.8G	/tmp/pw/dl
```

## 失败/跳过清单
```
luci-app-passwall  (missing after bulk build)
luci-i18n-passwall-zh-cn  (missing after bulk build)
luci-app-passwall2  (missing after bulk build)
luci-i18n-passwall2-zh-cn  (missing after bulk build)
luci-app-openclash  (missing after bulk build)
luci-i18n-openclash-zh-cn  (missing after bulk build)
luci-app-nikki  (missing after bulk build)
luci-i18n-nikki-zh-cn  (missing after bulk build)
luci-app-ssr-plus  (missing after bulk build)
luci-i18n-ssr-plus-zh-cn  (missing after bulk build)
luci-app-homeproxy  (missing after bulk build)
luci-i18n-homeproxy-zh-cn  (missing after bulk build)
nikki  (missing after bulk build)
kmod-tun  (missing after bulk build)
kmod-nft-tproxy  (missing after bulk build)
kmod-nft-socket  (missing after bulk build)
kmod-inet-diag  (missing after bulk build)
kmod-dummy  (missing after bulk build)
```

## 整合包结果
```
total 0
```

## log-bundle-defconfig.txt 尾部 30 行
```
feeds/video/frameworks/qt5/qt5base/Config.in:18:error: recursive dependency detected!
feeds/video/frameworks/qt5/qt5base/Config.in:18:	choice <choice> contains symbol PACKAGE_qt5base-gui
tmp/.config-package.in:163691:	symbol PACKAGE_qt5base-gui depends on BUILD_qt5base-gui_OPENGL_OPENGLES2
feeds/video/frameworks/qt5/qt5base/Config.in:23:	symbol BUILD_qt5base-gui_OPENGL_OPENGLES2 is part of choice <choice>
For a resolution refer to Documentation/kbuild/kconfig-language.rst
subsection "Kconfig recursive dependency limitations"

#
# configuration written to .config
#
```

## log-bundle-homeproxy.txt 尾部 30 行
```
make[2]: Entering directory '/tmp/pw/scripts/config'
make[2]: 'conf' is up to date.
make[2]: Leaving directory '/tmp/pw/scripts/config'
make[1]: Entering directory '/tmp/pw'
make[1]: *** No rule to make target 'package/proxy-bundle-homeproxy/compile'.  Stop.
make[1]: Leaving directory '/tmp/pw'
make: *** [/tmp/pw/include/toplevel.mk:272: package/proxy-bundle-homeproxy/compile] Error 2
```

## log-bundle-nikki.txt 尾部 30 行
```
make[2]: Entering directory '/tmp/pw/scripts/config'
make[2]: 'conf' is up to date.
make[2]: Leaving directory '/tmp/pw/scripts/config'
make[1]: Entering directory '/tmp/pw'
make[1]: *** No rule to make target 'package/proxy-bundle-nikki/compile'.  Stop.
make[1]: Leaving directory '/tmp/pw'
make: *** [/tmp/pw/include/toplevel.mk:272: package/proxy-bundle-nikki/compile] Error 2
```

## log-bundle-openclash.txt 尾部 30 行
```
make[2]: Entering directory '/tmp/pw/scripts/config'
make[2]: 'conf' is up to date.
make[2]: Leaving directory '/tmp/pw/scripts/config'
make[1]: Entering directory '/tmp/pw'
make[1]: *** No rule to make target 'package/proxy-bundle-openclash/compile'.  Stop.
make[1]: Leaving directory '/tmp/pw'
make: *** [/tmp/pw/include/toplevel.mk:272: package/proxy-bundle-openclash/compile] Error 2
```

## log-bundle-passwall.txt 尾部 30 行
```
make[2]: Entering directory '/tmp/pw/scripts/config'
make[2]: 'conf' is up to date.
make[2]: Leaving directory '/tmp/pw/scripts/config'
time: target/linux/prereq#0.12#0.15#0.25
Checking 'python3-dev'... ok.
Checking 'python3-setuptools'... ok.
Checking 'swig'... ok.
make[1]: Entering directory '/tmp/pw'
make[1]: *** No rule to make target 'package/proxy-bundle-passwall/compile'.  Stop.
make[1]: Leaving directory '/tmp/pw'
make: *** [/tmp/pw/include/toplevel.mk:272: package/proxy-bundle-passwall/compile] Error 2
```

## log-bundle-passwall2.txt 尾部 30 行
```
make[2]: Entering directory '/tmp/pw/scripts/config'
make[2]: 'conf' is up to date.
make[2]: Leaving directory '/tmp/pw/scripts/config'
make[1]: Entering directory '/tmp/pw'
make[1]: *** No rule to make target 'package/proxy-bundle-passwall2/compile'.  Stop.
make[1]: Leaving directory '/tmp/pw'
make: *** [/tmp/pw/include/toplevel.mk:272: package/proxy-bundle-passwall2/compile] Error 2
```

## log-bundle-ssr-plus.txt 尾部 30 行
```
make[2]: Entering directory '/tmp/pw/scripts/config'
make[2]: 'conf' is up to date.
make[2]: Leaving directory '/tmp/pw/scripts/config'
make[1]: Entering directory '/tmp/pw'
make[1]: *** No rule to make target 'package/proxy-bundle-ssr-plus/compile'.  Stop.
make[1]: Leaving directory '/tmp/pw'
make: *** [/tmp/pw/include/toplevel.mk:272: package/proxy-bundle-ssr-plus/compile] Error 2
```

## log-defconfig-prune.txt 尾部 30 行
```
feeds/video/frameworks/qt5/qt5base/Config.in:18:error: recursive dependency detected!
feeds/video/frameworks/qt5/qt5base/Config.in:18:	choice <choice> contains symbol PACKAGE_qt5base-gui
tmp/.config-package.in:163691:	symbol PACKAGE_qt5base-gui depends on BUILD_qt5base-gui_OPENGL_OPENGLES2
feeds/video/frameworks/qt5/qt5base/Config.in:23:	symbol BUILD_qt5base-gui_OPENGL_OPENGLES2 is part of choice <choice>
For a resolution refer to Documentation/kbuild/kconfig-language.rst
subsection "Kconfig recursive dependency limitations"

#
# configuration written to .config
#
```

## log-packages.txt 尾部 30 行
```
 make[2] -C package/network/services/hostapd compile
 make[2] -C package/system/apk compile
 make[2] -C package/network/config/netifd compile
 make[2] -C package/system/ubox compile
 make[2] -C feeds/luci/modules/luci-base compile
 make[2] -C feeds/packages/net/curl compile
 make[2] -C package/network/config/wifi-scripts compile
 make[2] -C package/system/urandom-seed compile
 make[2] -C package/system/procd compile
 make[2] -C feeds/luci/modules/luci-lua-runtime compile
 make[2] -C package/system/hardware-support compile
 make[2] -C feeds/luci/modules/luci-compat compile
 make[2] -C package/kernel/linux compile
 make[2] -C package/system/fstools compile
 make[2] -C package/network/utils/fullconenat-nft compile
 make[2] -C package/network/utils/nftables compile
 make[2] -C feeds/packages/net/sing-box compile
 make[2] -C package/libs/libnetfilter-conntrack compile
 make[2] -C package/network/utils/iptables compile
 make[2] -C feeds/packages/utils/bluez compile
 make[2] -C package/firmware/rtl826x-firmware compile
 make[2] -C package/kernel/mac80211 compile
 make[2] -C package/network/services/shellsync compile
 make[2] -C package/base-files compile
 make[2] -C package/boot/uboot-tools compile
 make[2] -C package/network/config/firewall4 compile
 make[2] -C package/network/services/dnsmasq compile
make: *** wait: No child processes.  Stop.
make: *** Waiting for unfinished jobs....
make: *** wait: No child processes.  Stop.
```

## log-retry-luci-app-homeproxy.txt 尾部 30 行
```
 make[2] -C package/libs/zlib compile
 make[2] -C package/libs/musl-fts compile
 make[2] -C package/libs/libffi compile
 make[2] -C package/libs/libmd compile
 make[2] -C package/libs/libnl-tiny compile
 make[2] -C package/libs/ncurses compile
 make[2] -C package/libs/jansson compile
 make[2] -C package/libs/libmnl compile
 make[2] -C feeds/packages/lang/golang/golang host-compile
 make[2] -C package/libs/libubox compile
 make[2] -C package/libs/pcre2 compile
 make[2] -C package/utils/util-linux compile
 make[2] -C package/libs/libnftnl compile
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

## log-retry-luci-app-nikki.txt 尾部 30 行
```
 make[2] -C package/system/uci compile
 make[2] -C feeds/packages/libs/gnutls compile
 make[2] -C feeds/packages/utils/yq compile
 make[2] -C package/libs/libselinux compile
 make[2] -C package/network/services/odhcpd compile
 make[2] -C package/utils/util-linux compile
 make[2] -C package/libs/libbpf compile
 make[2] -C package/utils/ucode compile
 make[2] -C package/network/utils/iwinfo compile
 make[2] -C feeds/packages/net/cgi-io compile
 make[2] -C feeds/packages/net/curl compile
 make[2] -C package/libs/udebug compile
 make[2] -C package/utils/mtd-utils compile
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
 make[2] -C package/network/config/firewall4 compile
 make[2] -C package/network/utils/iproute2 compile
 make[2] -C feeds/small/nikki compile
 make[2] -C feeds/small/luci-app-nikki compile
```

## log-retry-luci-app-openclash.txt 尾部 30 行
```
 make[2] -C package/libs/elfutils compile
 make[2] -C package/utils/ucode compile
 make[2] -C package/network/utils/iwinfo compile
 make[2] -C feeds/packages/net/cgi-io compile
 make[2] -C feeds/luci/contrib/package/ucode-mod-lua compile
 make[2] -C feeds/packages/utils/bash compile
 make[2] -C feeds/packages/libs/gnutls compile
 make[2] -C feeds/packages/lang/ruby compile
 make[2] -C package/libs/udebug compile
 make[2] -C package/libs/libbpf compile
 make[2] -C feeds/luci/contrib/package/lucihttp compile
 make[2] -C package/system/rpcd compile
 make[2] -C feeds/luci/contrib/package/ucode-mod-html compile
 make[2] -C feeds/luci/libs/luci-lib-base compile
 make[2] -C feeds/packages/net/curl compile
 make[2] -C package/system/ubox compile
 make[2] -C feeds/luci/libs/rpcd-mod-luci compile
 make[2] -C package/system/fstools compile
 make[2] -C feeds/luci/modules/luci-base compile
 make[2] -C package/system/procd compile
 make[2] -C package/system/hardware-support compile
 make[2] -C package/kernel/linux compile
 make[2] -C package/libs/libnetfilter-conntrack compile
 make[2] -C package/network/utils/nftables compile
 make[2] -C package/network/utils/iptables compile
 make[2] -C package/network/services/dnsmasq compile
 make[2] -C package/network/utils/iproute2 compile
 make[2] -C feeds/luci/modules/luci-lua-runtime compile
 make[2] -C feeds/luci/modules/luci-compat compile
 make[2] -C feeds/luci/applications/luci-app-openclash compile
```

## log-retry-luci-app-passwall.txt 尾部 30 行
```
 make[2] -C package/libs/libxml2 host-compile
 make[2] -C package/kernel/gpio-button-hotplug compile
 make[2] -C feeds/packages/lang/golang/golang1.27 host-compile
 make[2] -C package/libs/toolchain compile
 make[2] -C package/libs/gettext-full host-compile
 make[2] -C package/libs/libunistring compile
 make[2] -C package/system/ca-certificates compile
 make[2] -C feeds/packages/libs/nghttp2 compile
 make[2] -C package/libs/openssl compile
 make[2] -C feeds/packages/net/dns2socks compile
 make[2] -C feeds/packages/net/ipt2socks compile
 make[2] -C feeds/packages/libs/yaml compile
 make[2] -C feeds/packages/net/microsocks compile
 make[2] -C feeds/packages/net/tcping compile
 make[2] -C feeds/packages/utils/unzip compile
 make[2] -C package/firmware/linux-firmware compile
 make[2] -C package/libs/libsepol compile
 make[2] -C package/libs/musl-fts compile
 make[2] -C package/utils/bzip2 compile
 make[2] -C package/libs/argp-standalone compile
 make[2] -C package/libs/libmnl compile
 make[2] -C package/network/utils/resolveip compile
 make[2] -C feeds/packages/lang/lua/lua5.4 compile
 make[2] -C package/libs/libtool compile
 make[2] -C feeds/packages/libs/libev compile
 make[2] -C feeds/packages/lang/golang/golang host-compile
 make[2] -C feeds/packages/libs/libcronet compile
    ERROR: package/feeds/packages/rust [host] failed to build.
make -r package/feeds/luci/luci-app-passwall/compile: build failed. Please re-run make with -j1 V=s or V=sc for a higher verbosity level to see what's going on
make: *** [/tmp/pw/include/toplevel.mk:272: package/feeds/luci/luci-app-passwall/compile] Error 1
```

## log-retry-luci-app-passwall2.txt 尾部 30 行
```
 make[2] -C package/libs/elfutils compile
 make[2] -C package/libs/libnftnl compile
 make[2] -C package/utils/ucode compile
 make[2] -C package/network/utils/iwinfo compile
 make[2] -C feeds/luci/contrib/package/ucode-mod-html compile
 make[2] -C feeds/luci/contrib/package/ucode-mod-lua compile
 make[2] -C feeds/packages/utils/acl compile
 make[2] -C feeds/packages/libs/gnutls compile
 make[2] -C package/libs/libselinux compile
 make[2] -C package/libs/udebug compile
 make[2] -C package/utils/util-linux compile
 make[2] -C package/libs/libbpf compile
 make[2] -C feeds/luci/contrib/package/lucihttp compile
 make[2] -C package/system/rpcd compile
 make[2] -C feeds/luci/libs/luci-lib-base compile
 make[2] -C feeds/packages/utils/coreutils compile
 make[2] -C feeds/packages/net/curl compile
 make[2] -C package/system/ubox compile
 make[2] -C package/utils/mtd-utils compile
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

## log-retry-luci-app-ssr-plus.txt 尾部 30 行
```
 make[2] -C feeds/packages/utils/coreutils compile
 make[2] -C feeds/packages/net/curl compile
 make[2] -C feeds/packages/lang/python/python-build host-compile
 make[2] -C package/libs/udebug compile
 make[2] -C package/utils/mtd-utils compile
 make[2] -C feeds/luci/contrib/package/lucihttp compile
 make[2] -C package/system/rpcd compile
 make[2] -C feeds/luci/contrib/package/ucode-mod-html compile
 make[2] -C feeds/luci/libs/luci-lib-base compile
 make[2] -C feeds/luci/contrib/package/ucode-mod-lua compile
 make[2] -C feeds/packages/lang/python/python-wheel host-compile
 make[2] -C package/system/ubox compile
 make[2] -C feeds/luci/libs/rpcd-mod-luci compile
 make[2] -C feeds/packages/lang/python/python-setuptools host-compile
 make[2] -C package/system/fstools compile
 make[2] -C feeds/luci/modules/luci-base compile
 make[2] -C package/system/procd compile
 make[2] -C package/system/hardware-support compile
 make[2] -C package/kernel/linux compile
 make[2] -C feeds/packages/utils/bluez compile
 make[2] -C package/libs/libnetfilter-conntrack compile
 make[2] -C package/network/utils/nftables compile
 make[2] -C package/network/utils/iptables compile
 make[2] -C feeds/packages/lang/python/python3 compile
 make[2] -C package/network/services/dnsmasq compile
 make[2] -C package/network/utils/iproute2 compile
 make[2] -C feeds/luci/modules/luci-lua-runtime compile
 make[2] -C feeds/luci/modules/luci-compat compile
 make[2] -C feeds/packages/net/nmap compile
 make[2] -C feeds/small/luci-app-ssr-plus compile
```

## log-retry-nikki.txt 尾部 30 行
```
 make[2] -C feeds/packages/utils/yq compile
 make[2] -C package/libs/libubox compile
 make[2] -C package/libs/pcre2 compile
 make[2] -C package/libs/ncurses compile
 make[2] -C package/libs/libnftnl compile
 make[2] -C package/libs/elfutils compile
 make[2] -C package/libs/nettle compile
 make[2] -C feeds/packages/libs/libidn2 compile
 make[2] -C package/libs/libselinux compile
 make[2] -C package/system/ubus compile
 make[2] -C package/system/uci compile
 make[2] -C package/utils/util-linux compile
 make[2] -C package/libs/libbpf compile
 make[2] -C feeds/packages/libs/gnutls compile
 make[2] -C package/utils/ucode compile
 make[2] -C package/network/services/odhcpd compile
 make[2] -C package/utils/mtd-utils compile
 make[2] -C feeds/packages/net/curl compile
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
