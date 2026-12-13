# 最近一轮构建诊断

| 项 | 值 |
| --- | --- |
| job 结论 | cancelled |
| 触发 | push / main |
| 提交 | d3adc229 |
| 时间(UTC) | 2026-12-13T14:23:27Z |

## 磁盘
```
Filesystem            Size  Used Avail Use% Mounted on
/dev/mapper/cow-root   72G   41G   32G  57% /
/dev/mapper/cow-root   72G   41G   32G  57% /

19G	/tmp/pw/build_dir
1.6G	/tmp/pw/staging_dir
19M	/tmp/pw/bin
1.4G	/tmp/pw/dl
```

## 失败/跳过清单
```
luci-app-passwall  (compile failed rc=2, 看 log-luci-app-passwall.txt)
luci-i18n-passwall-zh-cn  (not found)
luci-i18n-passwall2-zh-cn  (not found)
```

## 整合包结果
```
(无)
```

## log-luci-app-openclash.txt 尾部 30 行
```
 make[2] -C package/libs/libubox compile
 make[2] -C package/libs/zlib compile
 make[2] -C package/system/ubus compile
 make[2] -C package/system/uci compile
 make[2] -C feeds/packages/net/cgi-io compile
 make[2] -C feeds/luci/libs/luci-lib-ip compile
 make[2] -C feeds/luci/libs/luci-lib-jsonc compile
 make[2] -C feeds/luci/libs/luci-lib-nixio compile
 make[2] -C package/libs/ncurses compile
 make[2] -C package/libs/nettle compile
 make[2] -C feeds/packages/libs/libidn2 compile
 make[2] -C feeds/packages/lang/ruby host-compile
 make[2] -C package/libs/pcre2 compile
 make[2] -C package/network/services/odhcpd compile
 make[2] -C package/utils/util-linux compile
 make[2] -C package/libs/elfutils compile
 make[2] -C package/utils/ucode compile
 make[2] -C package/network/utils/iwinfo compile
 make[2] -C feeds/luci/contrib/package/ucode-mod-html compile
 make[2] -C feeds/luci/contrib/package/ucode-mod-lua compile
 make[2] -C package/libs/readline compile
 make[2] -C feeds/packages/libs/gnutls compile
 make[2] -C package/libs/libselinux compile
 make[2] -C package/libs/udebug compile
 make[2] -C package/utils/mtd-utils compile
 make[2] -C package/libs/libbpf compile
 make[2] -C feeds/luci/contrib/package/lucihttp compile
 make[2] -C package/system/rpcd compile
 make[2] -C feeds/luci/libs/luci-lib-base compile
 make[2] -C feeds/packages/utils/bash compile
```

## log-luci-app-passwall.txt 尾部 30 行
```
make[2]: Entering directory '/tmp/pw/scripts/config'
make[2]: 'conf' is up to date.
make[2]: Leaving directory '/tmp/pw/scripts/config'
 make[1] package/feeds/luci/luci-app-passwall/compile
 make[2] -C feeds/luci/modules/luci-base host-compile
 make[2] -C package/utils/lua host-compile
 make[2] -C feeds/luci/contrib/package/csstidy host-compile
 make[2] -C package/libs/libjson-c host-compile
 make[2] -C package/devel/gperf host-compile
 make[2] -C package/libs/gnulib-l10n host-compile
 make[2] -C package/libs/libiconv-full host-compile
 make[2] -C package/libs/libunistring host-compile
 make[2] -C feeds/packages/lang/lua/luarocks host-compile
 make[2] -C package/libs/ncurses host-compile
 make[2] -C feeds/packages/lang/rust host-compile
 make[2] -C feeds/packages/lang/golang/golang-bootstrap host-compile
    ERROR: package/feeds/packages/rust [host] failed to build.
make -r package/feeds/luci/luci-app-passwall/compile: build failed. Please re-run make with -j1 V=s or V=sc for a higher verbosity level to see what's going on
make: *** [/tmp/pw/include/toplevel.mk:272: package/feeds/luci/luci-app-passwall/compile] Error 1
```

## log-luci-app-passwall2.txt 尾部 30 行
```
 make[2] -C package/libs/libnftnl compile
 make[2] -C package/utils/ucode compile
 make[2] -C package/network/utils/iwinfo compile
 make[2] -C feeds/luci/contrib/package/ucode-mod-html compile
 make[2] -C feeds/luci/contrib/package/ucode-mod-lua compile
 make[2] -C feeds/packages/utils/acl compile
 make[2] -C package/libs/nettle compile
 make[2] -C package/libs/libselinux compile
 make[2] -C package/libs/udebug compile
 make[2] -C package/utils/util-linux compile
 make[2] -C package/libs/libbpf compile
 make[2] -C feeds/luci/contrib/package/lucihttp compile
 make[2] -C package/system/rpcd compile
 make[2] -C feeds/luci/libs/luci-lib-base compile
 make[2] -C feeds/packages/utils/coreutils compile
 make[2] -C feeds/packages/libs/gnutls compile
 make[2] -C package/system/ubox compile
 make[2] -C package/utils/mtd-utils compile
 make[2] -C feeds/luci/libs/rpcd-mod-luci compile
 make[2] -C package/system/fstools compile
 make[2] -C feeds/luci/modules/luci-base compile
 make[2] -C package/system/procd compile
 make[2] -C feeds/luci/modules/luci-lua-runtime compile
 make[2] -C package/system/hardware-support compile
 make[2] -C feeds/luci/modules/luci-compat compile
 make[2] -C package/kernel/linux compile
 make[2] -C package/network/utils/iptables compile
 make[2] -C package/network/utils/iproute2 compile
 make[2] -C feeds/packages/net/curl compile
 make[2] -C feeds/small/luci-app-passwall2 compile
```
