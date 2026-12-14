# 最近一轮构建诊断

| 项 | 值 |
| --- | --- |
| job 结论 | success |
| 触发 | workflow_dispatch / main |
| 提交 | 277e033f |
| 时间(UTC) | 2026-12-14T09:12:43Z |

## 磁盘
```
Filesystem            Size  Used Avail Use% Mounted on
/dev/mapper/cow-root  145G   46G  100G  32% /
/dev/mapper/cow-root  145G   46G  100G  32% /

19G	/tmp/pw/build_dir
2.6G	/tmp/pw/staging_dir
121M	/tmp/pw/bin
3.2G	/tmp/pw/dl
```

## 失败/跳过清单
```
bundle-passwall (failed)
bundle-passwall2 (failed)
bundle-openclash (failed)
bundle-nikki (failed)
bundle-ssr-plus (failed)
bundle-homeproxy (failed)
```

## 整合包结果
```
total 0
```

## log-bundle-homeproxy.txt 尾部 30 行
```
make[2]: Entering directory '/tmp/pw/package/system/usign'
echo "usign" >> /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/pkginfo/usign.default.install
make[2]: Leaving directory '/tmp/pw/package/system/usign'
time: package/system/usign/compile#0.03#0.02#0.06
make[2]: Entering directory '/tmp/pw/package/utils/jsonfilter'
echo "jsonfilter" >> /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/pkginfo/jsonfilter.default.install
make[2]: Leaving directory '/tmp/pw/package/utils/jsonfilter'
time: package/utils/jsonfilter/compile#0.04#0.02#0.06
make[2]: Entering directory '/tmp/pw/package/proxy-bundle-homeproxy'
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/.prepared_d643525240cf46da724b9ce87ce222a6_6664517399ebbbc92a37c5bb081b5c53_check
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/.prepared_d643525240cf46da724b9ce87ce222a6_6664517399ebbbc92a37c5bb081b5c53
rm -f /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/.configured_*
rm -f /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/stamp/.proxy-bundle-homeproxy_installed
(cd /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/./; if [ -x ./configure ]; then find /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/ -name config.guess | xargs -r chmod u+w; find /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/ -name config.guess | xargs -r -n1 cp --remove-destination /tmp/pw/scripts/config.guess; find /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/ -name config.sub | xargs -r chmod u+w; find /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/ -name config.sub | xargs -r -n1 cp --remove-destination /tmp/pw/scripts/config.sub; AR="aarch64-openwrt-linux-musl-gcc-ar" AS="aarch64-openwrt-linux-musl-gcc -c -Os -pipe -mcpu=cortex-a53 -fno-caller-saves -fno-plt -fhonour-copts -fmacro-prefix-map=/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0=proxy-bundle-homeproxy-1.0.0 -fmacro-prefix-map=/tmp/pw/staging_dir/target-aarch64_cortex-a53_musl=staging_dir/target-aarch64_cortex-a53_musl -Wl,-z,max-page-size=4096 -Wformat -Werror=format-security -fstack-protector -D_FORTIFY_SOURCE=1 -Wl,-z,now -Wl,-z,relro -Wl,-z,pack-relative-relocs" LD="aarch64-openwrt-linux-musl-ld.bfd" NM="aarch64-openwrt-linux-musl-gcc-nm" CC="aarch64-openwrt-linux-musl-gcc" GCC="aarch64-openwrt-linux-musl-gcc" CXX="aarch64-openwrt-linux-musl-g++" RANLIB="aarch64-openwrt-linux-musl-gcc-ranlib" STRIP=aarch64-openwrt-linux-musl-strip OBJCOPY=aarch64-openwrt-linux-musl-objcopy OBJDUMP=aarch64-openwrt-linux-musl-objdump SIZE=aarch64-openwrt-linux-musl-size CFLAGS="-Os -pipe -mcpu=cortex-a53 -fno-caller-saves -fno-plt -fhonour-copts -fmacro-prefix-map=/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0=proxy-bundle-homeproxy-1.0.0 -fmacro-prefix-map=/tmp/pw/staging_dir/target-aarch64_cortex-a53_musl=staging_dir/target-aarch64_cortex-a53_musl -Wl,-z,max-page-size=4096 -Wformat -Werror=format-security -fstack-protector -D_FORTIFY_SOURCE=1 -Wl,-z,now -Wl,-z,relro -Wl,-z,pack-relative-relocs " CXXFLAGS="-Os -pipe -mcpu=cortex-a53 -fno-caller-saves -fno-plt -fhonour-copts -fmacro-prefix-map=/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0=proxy-bundle-homeproxy-1.0.0 -fmacro-prefix-map=/tmp/pw/staging_dir/target-aarch64_cortex-a53_musl=staging_dir/target-aarch64_cortex-a53_musl -Wl,-z,max-page-size=4096 -Wformat -Werror=format-security -fstack-protector -D_FORTIFY_SOURCE=1 -Wl,-z,now -Wl,-z,relro -Wl,-z,pack-relative-relocs " CPPFLAGS="-I/tmp/pw/staging_dir/toolchain-aarch64_cortex-a53_gcc-14.4.0_musl/usr/include -I/tmp/pw/staging_dir/toolchain-aarch64_cortex-a53_gcc-14.4.0_musl/include -I/tmp/pw/staging_dir/toolchain-aarch64_cortex-a53_gcc-14.4.0_musl/include/fortify " LDFLAGS="-L/tmp/pw/staging_dir/toolchain-aarch64_cortex-a53_gcc-14.4.0_musl/usr/lib -L/tmp/pw/staging_dir/toolchain-aarch64_cortex-a53_gcc-14.4.0_musl/lib -fuse-ld=bfd -zmax-page-size=4096 -znow -zrelro -zpack-relative-relocs "   ./configure --target=aarch64-openwrt-linux --host=aarch64-openwrt-linux --build=x86_64-pc-linux-gnu --disable-dependency-tracking --program-prefix="" --program-suffix="" --prefix=/usr --exec-prefix=/usr --bindir=/usr/bin --sbindir=/usr/sbin --libexecdir=/usr/lib --sysconfdir=/etc --datadir=/usr/share --localstatedir=/var --mandir=/usr/man --infodir=/usr/info --disable-nls  ; fi; )
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/.configured_68b329da9893e34099c7d8ad5cb9c940
rm -f /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/.built
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/.built_check
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/.built
rm -rf /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-homeproxy
mkdir -p /tmp/pw/bin/targets/airoha/an7581/packages /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-homeproxy-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-homeproxy /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/pkginfo
合并 3 个包到 proxy-bundle-homeproxy
  +  ( 个文件)
cp: cannot stat 'rc/.': No such file or directory
make[2]: *** [Makefile:70: /tmp/pw/bin/packages/aarch64_cortex-a53/base/proxy-bundle-homeproxy-1.0.0-r1.apk] Error 1
make[2]: Leaving directory '/tmp/pw/package/proxy-bundle-homeproxy'
time: package/proxy-bundle-homeproxy/compile#0.14#0.03#0.18
    ERROR: package/proxy-bundle-homeproxy failed to build.
make[1]: *** [package/Makefile:255: package/proxy-bundle-homeproxy/compile] Error 1
make[1]: Leaving directory '/tmp/pw'
make: *** [/tmp/pw/include/toplevel.mk:272: package/proxy-bundle-homeproxy/compile] Error 2
```

## log-bundle-nikki.txt 尾部 30 行
```
make[2]: Entering directory '/tmp/pw/package/system/usign'
echo "usign" >> /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/pkginfo/usign.default.install
make[2]: Leaving directory '/tmp/pw/package/system/usign'
time: package/system/usign/compile#0.04#0.02#0.06
make[2]: Entering directory '/tmp/pw/package/utils/jsonfilter'
echo "jsonfilter" >> /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/pkginfo/jsonfilter.default.install
make[2]: Leaving directory '/tmp/pw/package/utils/jsonfilter'
time: package/utils/jsonfilter/compile#0.04#0.02#0.06
make[2]: Entering directory '/tmp/pw/package/proxy-bundle-nikki'
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/.prepared_0ff29c3540222052d5e1a870ed45a404_6664517399ebbbc92a37c5bb081b5c53_check
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/.prepared_0ff29c3540222052d5e1a870ed45a404_6664517399ebbbc92a37c5bb081b5c53
rm -f /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/.configured_*
rm -f /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/stamp/.proxy-bundle-nikki_installed
(cd /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/./; if [ -x ./configure ]; then find /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/ -name config.guess | xargs -r chmod u+w; find /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/ -name config.guess | xargs -r -n1 cp --remove-destination /tmp/pw/scripts/config.guess; find /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/ -name config.sub | xargs -r chmod u+w; find /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/ -name config.sub | xargs -r -n1 cp --remove-destination /tmp/pw/scripts/config.sub; AR="aarch64-openwrt-linux-musl-gcc-ar" AS="aarch64-openwrt-linux-musl-gcc -c -Os -pipe -mcpu=cortex-a53 -fno-caller-saves -fno-plt -fhonour-copts -fmacro-prefix-map=/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0=proxy-bundle-nikki-1.0.0 -fmacro-prefix-map=/tmp/pw/staging_dir/target-aarch64_cortex-a53_musl=staging_dir/target-aarch64_cortex-a53_musl -Wl,-z,max-page-size=4096 -Wformat -Werror=format-security -fstack-protector -D_FORTIFY_SOURCE=1 -Wl,-z,now -Wl,-z,relro -Wl,-z,pack-relative-relocs" LD="aarch64-openwrt-linux-musl-ld.bfd" NM="aarch64-openwrt-linux-musl-gcc-nm" CC="aarch64-openwrt-linux-musl-gcc" GCC="aarch64-openwrt-linux-musl-gcc" CXX="aarch64-openwrt-linux-musl-g++" RANLIB="aarch64-openwrt-linux-musl-gcc-ranlib" STRIP=aarch64-openwrt-linux-musl-strip OBJCOPY=aarch64-openwrt-linux-musl-objcopy OBJDUMP=aarch64-openwrt-linux-musl-objdump SIZE=aarch64-openwrt-linux-musl-size CFLAGS="-Os -pipe -mcpu=cortex-a53 -fno-caller-saves -fno-plt -fhonour-copts -fmacro-prefix-map=/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0=proxy-bundle-nikki-1.0.0 -fmacro-prefix-map=/tmp/pw/staging_dir/target-aarch64_cortex-a53_musl=staging_dir/target-aarch64_cortex-a53_musl -Wl,-z,max-page-size=4096 -Wformat -Werror=format-security -fstack-protector -D_FORTIFY_SOURCE=1 -Wl,-z,now -Wl,-z,relro -Wl,-z,pack-relative-relocs " CXXFLAGS="-Os -pipe -mcpu=cortex-a53 -fno-caller-saves -fno-plt -fhonour-copts -fmacro-prefix-map=/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0=proxy-bundle-nikki-1.0.0 -fmacro-prefix-map=/tmp/pw/staging_dir/target-aarch64_cortex-a53_musl=staging_dir/target-aarch64_cortex-a53_musl -Wl,-z,max-page-size=4096 -Wformat -Werror=format-security -fstack-protector -D_FORTIFY_SOURCE=1 -Wl,-z,now -Wl,-z,relro -Wl,-z,pack-relative-relocs " CPPFLAGS="-I/tmp/pw/staging_dir/toolchain-aarch64_cortex-a53_gcc-14.4.0_musl/usr/include -I/tmp/pw/staging_dir/toolchain-aarch64_cortex-a53_gcc-14.4.0_musl/include -I/tmp/pw/staging_dir/toolchain-aarch64_cortex-a53_gcc-14.4.0_musl/include/fortify " LDFLAGS="-L/tmp/pw/staging_dir/toolchain-aarch64_cortex-a53_gcc-14.4.0_musl/usr/lib -L/tmp/pw/staging_dir/toolchain-aarch64_cortex-a53_gcc-14.4.0_musl/lib -fuse-ld=bfd -zmax-page-size=4096 -znow -zrelro -zpack-relative-relocs "   ./configure --target=aarch64-openwrt-linux --host=aarch64-openwrt-linux --build=x86_64-pc-linux-gnu --disable-dependency-tracking --program-prefix="" --program-suffix="" --prefix=/usr --exec-prefix=/usr --bindir=/usr/bin --sbindir=/usr/sbin --libexecdir=/usr/lib --sysconfdir=/etc --datadir=/usr/share --localstatedir=/var --mandir=/usr/man --infodir=/usr/info --disable-nls  ; fi; )
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/.configured_68b329da9893e34099c7d8ad5cb9c940
rm -f /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/.built
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/.built_check
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/.built
rm -rf /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-nikki
mkdir -p /tmp/pw/bin/targets/airoha/an7581/packages /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-nikki-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-nikki /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/pkginfo
合并 4 个包到 proxy-bundle-nikki
  +  ( 个文件)
cp: cannot stat 'rc/.': No such file or directory
make[2]: *** [Makefile:70: /tmp/pw/bin/packages/aarch64_cortex-a53/base/proxy-bundle-nikki-1.0.0-r1.apk] Error 1
make[2]: Leaving directory '/tmp/pw/package/proxy-bundle-nikki'
time: package/proxy-bundle-nikki/compile#0.13#0.03#0.17
    ERROR: package/proxy-bundle-nikki failed to build.
make[1]: *** [package/Makefile:255: package/proxy-bundle-nikki/compile] Error 1
make[1]: Leaving directory '/tmp/pw'
make: *** [/tmp/pw/include/toplevel.mk:272: package/proxy-bundle-nikki/compile] Error 2
```

## log-bundle-openclash.txt 尾部 30 行
```
make[2]: Entering directory '/tmp/pw/package/system/usign'
echo "usign" >> /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/pkginfo/usign.default.install
make[2]: Leaving directory '/tmp/pw/package/system/usign'
time: package/system/usign/compile#0.04#0.02#0.06
make[2]: Entering directory '/tmp/pw/package/utils/jsonfilter'
echo "jsonfilter" >> /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/pkginfo/jsonfilter.default.install
make[2]: Leaving directory '/tmp/pw/package/utils/jsonfilter'
time: package/utils/jsonfilter/compile#0.05#0.01#0.06
make[2]: Entering directory '/tmp/pw/package/proxy-bundle-openclash'
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/.prepared_8e3fca40db01ec6f4b04814d60266a8e_6664517399ebbbc92a37c5bb081b5c53_check
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/.prepared_8e3fca40db01ec6f4b04814d60266a8e_6664517399ebbbc92a37c5bb081b5c53
rm -f /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/.configured_*
rm -f /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/stamp/.proxy-bundle-openclash_installed
(cd /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/./; if [ -x ./configure ]; then find /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/ -name config.guess | xargs -r chmod u+w; find /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/ -name config.guess | xargs -r -n1 cp --remove-destination /tmp/pw/scripts/config.guess; find /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/ -name config.sub | xargs -r chmod u+w; find /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/ -name config.sub | xargs -r -n1 cp --remove-destination /tmp/pw/scripts/config.sub; AR="aarch64-openwrt-linux-musl-gcc-ar" AS="aarch64-openwrt-linux-musl-gcc -c -Os -pipe -mcpu=cortex-a53 -fno-caller-saves -fno-plt -fhonour-copts -fmacro-prefix-map=/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0=proxy-bundle-openclash-1.0.0 -fmacro-prefix-map=/tmp/pw/staging_dir/target-aarch64_cortex-a53_musl=staging_dir/target-aarch64_cortex-a53_musl -Wl,-z,max-page-size=4096 -Wformat -Werror=format-security -fstack-protector -D_FORTIFY_SOURCE=1 -Wl,-z,now -Wl,-z,relro -Wl,-z,pack-relative-relocs" LD="aarch64-openwrt-linux-musl-ld.bfd" NM="aarch64-openwrt-linux-musl-gcc-nm" CC="aarch64-openwrt-linux-musl-gcc" GCC="aarch64-openwrt-linux-musl-gcc" CXX="aarch64-openwrt-linux-musl-g++" RANLIB="aarch64-openwrt-linux-musl-gcc-ranlib" STRIP=aarch64-openwrt-linux-musl-strip OBJCOPY=aarch64-openwrt-linux-musl-objcopy OBJDUMP=aarch64-openwrt-linux-musl-objdump SIZE=aarch64-openwrt-linux-musl-size CFLAGS="-Os -pipe -mcpu=cortex-a53 -fno-caller-saves -fno-plt -fhonour-copts -fmacro-prefix-map=/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0=proxy-bundle-openclash-1.0.0 -fmacro-prefix-map=/tmp/pw/staging_dir/target-aarch64_cortex-a53_musl=staging_dir/target-aarch64_cortex-a53_musl -Wl,-z,max-page-size=4096 -Wformat -Werror=format-security -fstack-protector -D_FORTIFY_SOURCE=1 -Wl,-z,now -Wl,-z,relro -Wl,-z,pack-relative-relocs " CXXFLAGS="-Os -pipe -mcpu=cortex-a53 -fno-caller-saves -fno-plt -fhonour-copts -fmacro-prefix-map=/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0=proxy-bundle-openclash-1.0.0 -fmacro-prefix-map=/tmp/pw/staging_dir/target-aarch64_cortex-a53_musl=staging_dir/target-aarch64_cortex-a53_musl -Wl,-z,max-page-size=4096 -Wformat -Werror=format-security -fstack-protector -D_FORTIFY_SOURCE=1 -Wl,-z,now -Wl,-z,relro -Wl,-z,pack-relative-relocs " CPPFLAGS="-I/tmp/pw/staging_dir/toolchain-aarch64_cortex-a53_gcc-14.4.0_musl/usr/include -I/tmp/pw/staging_dir/toolchain-aarch64_cortex-a53_gcc-14.4.0_musl/include -I/tmp/pw/staging_dir/toolchain-aarch64_cortex-a53_gcc-14.4.0_musl/include/fortify " LDFLAGS="-L/tmp/pw/staging_dir/toolchain-aarch64_cortex-a53_gcc-14.4.0_musl/usr/lib -L/tmp/pw/staging_dir/toolchain-aarch64_cortex-a53_gcc-14.4.0_musl/lib -fuse-ld=bfd -zmax-page-size=4096 -znow -zrelro -zpack-relative-relocs "   ./configure --target=aarch64-openwrt-linux --host=aarch64-openwrt-linux --build=x86_64-pc-linux-gnu --disable-dependency-tracking --program-prefix="" --program-suffix="" --prefix=/usr --exec-prefix=/usr --bindir=/usr/bin --sbindir=/usr/sbin --libexecdir=/usr/lib --sysconfdir=/etc --datadir=/usr/share --localstatedir=/var --mandir=/usr/man --infodir=/usr/info --disable-nls  ; fi; )
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/.configured_68b329da9893e34099c7d8ad5cb9c940
rm -f /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/.built
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/.built_check
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/.built
rm -rf /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-openclash
mkdir -p /tmp/pw/bin/targets/airoha/an7581/packages /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-openclash-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-openclash /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/pkginfo
合并 3 个包到 proxy-bundle-openclash
  +  ( 个文件)
cp: cannot stat 'rc/.': No such file or directory
make[2]: *** [Makefile:70: /tmp/pw/bin/packages/aarch64_cortex-a53/base/proxy-bundle-openclash-1.0.0-r1.apk] Error 1
make[2]: Leaving directory '/tmp/pw/package/proxy-bundle-openclash'
time: package/proxy-bundle-openclash/compile#0.14#0.03#0.17
    ERROR: package/proxy-bundle-openclash failed to build.
make[1]: *** [package/Makefile:255: package/proxy-bundle-openclash/compile] Error 1
make[1]: Leaving directory '/tmp/pw'
make: *** [/tmp/pw/include/toplevel.mk:272: package/proxy-bundle-openclash/compile] Error 2
```

## log-bundle-passwall.txt 尾部 30 行
```
cp -fpR /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/jsonfilter-2026.03.16~b9034210/ipkg-install/* /tmp/pw/tmp/stage-jsonfilter/
find /tmp/pw/tmp/stage-jsonfilter -name '*.la' | xargs -r rm -f; 
if [ -f /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/packages/jsonfilter.list ]; then /tmp/pw/scripts/clean-package.sh "/tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/packages/jsonfilter.list" "/tmp/pw/staging_dir/target-aarch64_cortex-a53_musl"; fi
if [ -d /tmp/pw/tmp/stage-jsonfilter ]; then (cd /tmp/pw/tmp/stage-jsonfilter; find ./ > /tmp/pw/tmp/stage-jsonfilter.files); 	SHELL= flock /tmp/pw/tmp/.staging-dir.flock -c ' mv /tmp/pw/tmp/stage-jsonfilter.files /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/packages/jsonfilter.list && cp -fpR /tmp/pw/tmp/stage-jsonfilter/* /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/; '; fi
rm -rf /tmp/pw/tmp/stage-jsonfilter
touch /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/stamp/.jsonfilter_installed
make[2]: Leaving directory '/tmp/pw/package/utils/jsonfilter'
time: package/utils/jsonfilter/compile#0.76#0.21#1.55
make[2]: Entering directory '/tmp/pw/package/proxy-bundle-passwall'
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall-1.0.0/.prepared_9540c8f62be6d277a8b7f8bfeed1649e_6664517399ebbbc92a37c5bb081b5c53_check
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall-1.0.0/.prepared_9540c8f62be6d277a8b7f8bfeed1649e_6664517399ebbbc92a37c5bb081b5c53
rm -f /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall-1.0.0/.configured_*
rm -f /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/stamp/.proxy-bundle-passwall_installed
(cd /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall-1.0.0/./; if [ -x ./configure ]; then find /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall-1.0.0/ -name config.guess | xargs -r chmod u+w; find /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall-1.0.0/ -name config.guess | xargs -r -n1 cp --remove-destination /tmp/pw/scripts/config.guess; find /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall-1.0.0/ -name config.sub | xargs -r chmod u+w; find /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall-1.0.0/ -name config.sub | xargs -r -n1 cp --remove-destination /tmp/pw/scripts/config.sub; AR="aarch64-openwrt-linux-musl-gcc-ar" AS="aarch64-openwrt-linux-musl-gcc -c -Os -pipe -mcpu=cortex-a53 -fno-caller-saves -fno-plt -fhonour-copts -fmacro-prefix-map=/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall-1.0.0=proxy-bundle-passwall-1.0.0 -fmacro-prefix-map=/tmp/pw/staging_dir/target-aarch64_cortex-a53_musl=staging_dir/target-aarch64_cortex-a53_musl -Wl,-z,max-page-size=4096 -Wformat -Werror=format-security -fstack-protector -D_FORTIFY_SOURCE=1 -Wl,-z,now -Wl,-z,relro -Wl,-z,pack-relative-relocs" LD="aarch64-openwrt-linux-musl-ld.bfd" NM="aarch64-openwrt-linux-musl-gcc-nm" CC="aarch64-openwrt-linux-musl-gcc" GCC="aarch64-openwrt-linux-musl-gcc" CXX="aarch64-openwrt-linux-musl-g++" RANLIB="aarch64-openwrt-linux-musl-gcc-ranlib" STRIP=aarch64-openwrt-linux-musl-strip OBJCOPY=aarch64-openwrt-linux-musl-objcopy OBJDUMP=aarch64-openwrt-linux-musl-objdump SIZE=aarch64-openwrt-linux-musl-size CFLAGS="-Os -pipe -mcpu=cortex-a53 -fno-caller-saves -fno-plt -fhonour-copts -fmacro-prefix-map=/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall-1.0.0=proxy-bundle-passwall-1.0.0 -fmacro-prefix-map=/tmp/pw/staging_dir/target-aarch64_cortex-a53_musl=staging_dir/target-aarch64_cortex-a53_musl -Wl,-z,max-page-size=4096 -Wformat -Werror=format-security -fstack-protector -D_FORTIFY_SOURCE=1 -Wl,-z,now -Wl,-z,relro -Wl,-z,pack-relative-relocs " CXXFLAGS="-Os -pipe -mcpu=cortex-a53 -fno-caller-saves -fno-plt -fhonour-copts -fmacro-prefix-map=/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall-1.0.0=proxy-bundle-passwall-1.0.0 -fmacro-prefix-map=/tmp/pw/staging_dir/target-aarch64_cortex-a53_musl=staging_dir/target-aarch64_cortex-a53_musl -Wl,-z,max-page-size=4096 -Wformat -Werror=format-security -fstack-protector -D_FORTIFY_SOURCE=1 -Wl,-z,now -Wl,-z,relro -Wl,-z,pack-relative-relocs " CPPFLAGS="-I/tmp/pw/staging_dir/toolchain-aarch64_cortex-a53_gcc-14.4.0_musl/usr/include -I/tmp/pw/staging_dir/toolchain-aarch64_cortex-a53_gcc-14.4.0_musl/include -I/tmp/pw/staging_dir/toolchain-aarch64_cortex-a53_gcc-14.4.0_musl/include/fortify " LDFLAGS="-L/tmp/pw/staging_dir/toolchain-aarch64_cortex-a53_gcc-14.4.0_musl/usr/lib -L/tmp/pw/staging_dir/toolchain-aarch64_cortex-a53_gcc-14.4.0_musl/lib -fuse-ld=bfd -zmax-page-size=4096 -znow -zrelro -zpack-relative-relocs "   ./configure --target=aarch64-openwrt-linux --host=aarch64-openwrt-linux --build=x86_64-pc-linux-gnu --disable-dependency-tracking --program-prefix="" --program-suffix="" --prefix=/usr --exec-prefix=/usr --bindir=/usr/bin --sbindir=/usr/sbin --libexecdir=/usr/lib --sysconfdir=/etc --datadir=/usr/share --localstatedir=/var --mandir=/usr/man --infodir=/usr/info --disable-nls  ; fi; )
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall-1.0.0/.configured_68b329da9893e34099c7d8ad5cb9c940
rm -f /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall-1.0.0/.built
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall-1.0.0/.built_check
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall-1.0.0/.built
rm -rf /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-passwall
mkdir -p /tmp/pw/bin/targets/airoha/an7581/packages /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-passwall /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/pkginfo
合并 18 个包到 proxy-bundle-passwall
  +  ( 个文件)
cp: cannot stat 'rc/.': No such file or directory
make[2]: *** [Makefile:70: /tmp/pw/bin/packages/aarch64_cortex-a53/base/proxy-bundle-passwall-1.0.0-r1.apk] Error 1
make[2]: Leaving directory '/tmp/pw/package/proxy-bundle-passwall'
time: package/proxy-bundle-passwall/compile#0.14#0.04#0.19
    ERROR: package/proxy-bundle-passwall failed to build.
make[1]: *** [package/Makefile:255: package/proxy-bundle-passwall/compile] Error 1
make[1]: Leaving directory '/tmp/pw'
make: *** [/tmp/pw/include/toplevel.mk:272: package/proxy-bundle-passwall/compile] Error 2
```

## log-bundle-passwall2.txt 尾部 30 行
```
make[2]: Entering directory '/tmp/pw/package/system/usign'
echo "usign" >> /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/pkginfo/usign.default.install
make[2]: Leaving directory '/tmp/pw/package/system/usign'
time: package/system/usign/compile#0.04#0.01#0.06
make[2]: Entering directory '/tmp/pw/package/utils/jsonfilter'
echo "jsonfilter" >> /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/pkginfo/jsonfilter.default.install
make[2]: Leaving directory '/tmp/pw/package/utils/jsonfilter'
time: package/utils/jsonfilter/compile#0.05#0.01#0.06
make[2]: Entering directory '/tmp/pw/package/proxy-bundle-passwall2'
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall2-1.0.0/.prepared_a7f16b6ac69105e262bfbd9277b73408_6664517399ebbbc92a37c5bb081b5c53_check
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall2-1.0.0/.prepared_a7f16b6ac69105e262bfbd9277b73408_6664517399ebbbc92a37c5bb081b5c53
rm -f /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall2-1.0.0/.configured_*
rm -f /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/stamp/.proxy-bundle-passwall2_installed
(cd /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall2-1.0.0/./; if [ -x ./configure ]; then find /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall2-1.0.0/ -name config.guess | xargs -r chmod u+w; find /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall2-1.0.0/ -name config.guess | xargs -r -n1 cp --remove-destination /tmp/pw/scripts/config.guess; find /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall2-1.0.0/ -name config.sub | xargs -r chmod u+w; find /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall2-1.0.0/ -name config.sub | xargs -r -n1 cp --remove-destination /tmp/pw/scripts/config.sub; AR="aarch64-openwrt-linux-musl-gcc-ar" AS="aarch64-openwrt-linux-musl-gcc -c -Os -pipe -mcpu=cortex-a53 -fno-caller-saves -fno-plt -fhonour-copts -fmacro-prefix-map=/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall2-1.0.0=proxy-bundle-passwall2-1.0.0 -fmacro-prefix-map=/tmp/pw/staging_dir/target-aarch64_cortex-a53_musl=staging_dir/target-aarch64_cortex-a53_musl -Wl,-z,max-page-size=4096 -Wformat -Werror=format-security -fstack-protector -D_FORTIFY_SOURCE=1 -Wl,-z,now -Wl,-z,relro -Wl,-z,pack-relative-relocs" LD="aarch64-openwrt-linux-musl-ld.bfd" NM="aarch64-openwrt-linux-musl-gcc-nm" CC="aarch64-openwrt-linux-musl-gcc" GCC="aarch64-openwrt-linux-musl-gcc" CXX="aarch64-openwrt-linux-musl-g++" RANLIB="aarch64-openwrt-linux-musl-gcc-ranlib" STRIP=aarch64-openwrt-linux-musl-strip OBJCOPY=aarch64-openwrt-linux-musl-objcopy OBJDUMP=aarch64-openwrt-linux-musl-objdump SIZE=aarch64-openwrt-linux-musl-size CFLAGS="-Os -pipe -mcpu=cortex-a53 -fno-caller-saves -fno-plt -fhonour-copts -fmacro-prefix-map=/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall2-1.0.0=proxy-bundle-passwall2-1.0.0 -fmacro-prefix-map=/tmp/pw/staging_dir/target-aarch64_cortex-a53_musl=staging_dir/target-aarch64_cortex-a53_musl -Wl,-z,max-page-size=4096 -Wformat -Werror=format-security -fstack-protector -D_FORTIFY_SOURCE=1 -Wl,-z,now -Wl,-z,relro -Wl,-z,pack-relative-relocs " CXXFLAGS="-Os -pipe -mcpu=cortex-a53 -fno-caller-saves -fno-plt -fhonour-copts -fmacro-prefix-map=/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall2-1.0.0=proxy-bundle-passwall2-1.0.0 -fmacro-prefix-map=/tmp/pw/staging_dir/target-aarch64_cortex-a53_musl=staging_dir/target-aarch64_cortex-a53_musl -Wl,-z,max-page-size=4096 -Wformat -Werror=format-security -fstack-protector -D_FORTIFY_SOURCE=1 -Wl,-z,now -Wl,-z,relro -Wl,-z,pack-relative-relocs " CPPFLAGS="-I/tmp/pw/staging_dir/toolchain-aarch64_cortex-a53_gcc-14.4.0_musl/usr/include -I/tmp/pw/staging_dir/toolchain-aarch64_cortex-a53_gcc-14.4.0_musl/include -I/tmp/pw/staging_dir/toolchain-aarch64_cortex-a53_gcc-14.4.0_musl/include/fortify " LDFLAGS="-L/tmp/pw/staging_dir/toolchain-aarch64_cortex-a53_gcc-14.4.0_musl/usr/lib -L/tmp/pw/staging_dir/toolchain-aarch64_cortex-a53_gcc-14.4.0_musl/lib -fuse-ld=bfd -zmax-page-size=4096 -znow -zrelro -zpack-relative-relocs "   ./configure --target=aarch64-openwrt-linux --host=aarch64-openwrt-linux --build=x86_64-pc-linux-gnu --disable-dependency-tracking --program-prefix="" --program-suffix="" --prefix=/usr --exec-prefix=/usr --bindir=/usr/bin --sbindir=/usr/sbin --libexecdir=/usr/lib --sysconfdir=/etc --datadir=/usr/share --localstatedir=/var --mandir=/usr/man --infodir=/usr/info --disable-nls  ; fi; )
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall2-1.0.0/.configured_68b329da9893e34099c7d8ad5cb9c940
rm -f /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall2-1.0.0/.built
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall2-1.0.0/.built_check
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall2-1.0.0/.built
rm -rf /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall2-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-passwall2
mkdir -p /tmp/pw/bin/targets/airoha/an7581/packages /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-passwall2-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-passwall2 /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/pkginfo
合并 17 个包到 proxy-bundle-passwall2
  +  ( 个文件)
cp: cannot stat 'rc/.': No such file or directory
make[2]: *** [Makefile:70: /tmp/pw/bin/packages/aarch64_cortex-a53/base/proxy-bundle-passwall2-1.0.0-r1.apk] Error 1
make[2]: Leaving directory '/tmp/pw/package/proxy-bundle-passwall2'
time: package/proxy-bundle-passwall2/compile#0.15#0.03#0.18
    ERROR: package/proxy-bundle-passwall2 failed to build.
make[1]: *** [package/Makefile:255: package/proxy-bundle-passwall2/compile] Error 1
make[1]: Leaving directory '/tmp/pw'
make: *** [/tmp/pw/include/toplevel.mk:272: package/proxy-bundle-passwall2/compile] Error 2
```

## log-bundle-ssr-plus.txt 尾部 30 行
```
make[2]: Entering directory '/tmp/pw/package/system/usign'
echo "usign" >> /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/pkginfo/usign.default.install
make[2]: Leaving directory '/tmp/pw/package/system/usign'
time: package/system/usign/compile#0.04#0.01#0.06
make[2]: Entering directory '/tmp/pw/package/utils/jsonfilter'
echo "jsonfilter" >> /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/pkginfo/jsonfilter.default.install
make[2]: Leaving directory '/tmp/pw/package/utils/jsonfilter'
time: package/utils/jsonfilter/compile#0.04#0.02#0.06
make[2]: Entering directory '/tmp/pw/package/proxy-bundle-ssr-plus'
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-ssr-plus-1.0.0/.prepared_ebe390247243e7062f0583d890940265_6664517399ebbbc92a37c5bb081b5c53_check
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-ssr-plus-1.0.0/.prepared_ebe390247243e7062f0583d890940265_6664517399ebbbc92a37c5bb081b5c53
rm -f /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-ssr-plus-1.0.0/.configured_*
rm -f /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/stamp/.proxy-bundle-ssr-plus_installed
(cd /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-ssr-plus-1.0.0/./; if [ -x ./configure ]; then find /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-ssr-plus-1.0.0/ -name config.guess | xargs -r chmod u+w; find /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-ssr-plus-1.0.0/ -name config.guess | xargs -r -n1 cp --remove-destination /tmp/pw/scripts/config.guess; find /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-ssr-plus-1.0.0/ -name config.sub | xargs -r chmod u+w; find /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-ssr-plus-1.0.0/ -name config.sub | xargs -r -n1 cp --remove-destination /tmp/pw/scripts/config.sub; AR="aarch64-openwrt-linux-musl-gcc-ar" AS="aarch64-openwrt-linux-musl-gcc -c -Os -pipe -mcpu=cortex-a53 -fno-caller-saves -fno-plt -fhonour-copts -fmacro-prefix-map=/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-ssr-plus-1.0.0=proxy-bundle-ssr-plus-1.0.0 -fmacro-prefix-map=/tmp/pw/staging_dir/target-aarch64_cortex-a53_musl=staging_dir/target-aarch64_cortex-a53_musl -Wl,-z,max-page-size=4096 -Wformat -Werror=format-security -fstack-protector -D_FORTIFY_SOURCE=1 -Wl,-z,now -Wl,-z,relro -Wl,-z,pack-relative-relocs" LD="aarch64-openwrt-linux-musl-ld.bfd" NM="aarch64-openwrt-linux-musl-gcc-nm" CC="aarch64-openwrt-linux-musl-gcc" GCC="aarch64-openwrt-linux-musl-gcc" CXX="aarch64-openwrt-linux-musl-g++" RANLIB="aarch64-openwrt-linux-musl-gcc-ranlib" STRIP=aarch64-openwrt-linux-musl-strip OBJCOPY=aarch64-openwrt-linux-musl-objcopy OBJDUMP=aarch64-openwrt-linux-musl-objdump SIZE=aarch64-openwrt-linux-musl-size CFLAGS="-Os -pipe -mcpu=cortex-a53 -fno-caller-saves -fno-plt -fhonour-copts -fmacro-prefix-map=/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-ssr-plus-1.0.0=proxy-bundle-ssr-plus-1.0.0 -fmacro-prefix-map=/tmp/pw/staging_dir/target-aarch64_cortex-a53_musl=staging_dir/target-aarch64_cortex-a53_musl -Wl,-z,max-page-size=4096 -Wformat -Werror=format-security -fstack-protector -D_FORTIFY_SOURCE=1 -Wl,-z,now -Wl,-z,relro -Wl,-z,pack-relative-relocs " CXXFLAGS="-Os -pipe -mcpu=cortex-a53 -fno-caller-saves -fno-plt -fhonour-copts -fmacro-prefix-map=/tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-ssr-plus-1.0.0=proxy-bundle-ssr-plus-1.0.0 -fmacro-prefix-map=/tmp/pw/staging_dir/target-aarch64_cortex-a53_musl=staging_dir/target-aarch64_cortex-a53_musl -Wl,-z,max-page-size=4096 -Wformat -Werror=format-security -fstack-protector -D_FORTIFY_SOURCE=1 -Wl,-z,now -Wl,-z,relro -Wl,-z,pack-relative-relocs " CPPFLAGS="-I/tmp/pw/staging_dir/toolchain-aarch64_cortex-a53_gcc-14.4.0_musl/usr/include -I/tmp/pw/staging_dir/toolchain-aarch64_cortex-a53_gcc-14.4.0_musl/include -I/tmp/pw/staging_dir/toolchain-aarch64_cortex-a53_gcc-14.4.0_musl/include/fortify " LDFLAGS="-L/tmp/pw/staging_dir/toolchain-aarch64_cortex-a53_gcc-14.4.0_musl/usr/lib -L/tmp/pw/staging_dir/toolchain-aarch64_cortex-a53_gcc-14.4.0_musl/lib -fuse-ld=bfd -zmax-page-size=4096 -znow -zrelro -zpack-relative-relocs "   ./configure --target=aarch64-openwrt-linux --host=aarch64-openwrt-linux --build=x86_64-pc-linux-gnu --disable-dependency-tracking --program-prefix="" --program-suffix="" --prefix=/usr --exec-prefix=/usr --bindir=/usr/bin --sbindir=/usr/sbin --libexecdir=/usr/lib --sysconfdir=/etc --datadir=/usr/share --localstatedir=/var --mandir=/usr/man --infodir=/usr/info --disable-nls  ; fi; )
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-ssr-plus-1.0.0/.configured_68b329da9893e34099c7d8ad5cb9c940
rm -f /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-ssr-plus-1.0.0/.built
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-ssr-plus-1.0.0/.built_check
touch /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-ssr-plus-1.0.0/.built
rm -rf /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-ssr-plus-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-ssr-plus
mkdir -p /tmp/pw/bin/targets/airoha/an7581/packages /tmp/pw/build_dir/target-aarch64_cortex-a53_musl/proxy-bundle-ssr-plus-1.0.0/ipkg-aarch64_cortex-a53/proxy-bundle-ssr-plus /tmp/pw/staging_dir/target-aarch64_cortex-a53_musl/pkginfo
合并 14 个包到 proxy-bundle-ssr-plus
  +  ( 个文件)
cp: cannot stat 'rc/.': No such file or directory
make[2]: *** [Makefile:70: /tmp/pw/bin/packages/aarch64_cortex-a53/base/proxy-bundle-ssr-plus-1.0.0-r1.apk] Error 1
make[2]: Leaving directory '/tmp/pw/package/proxy-bundle-ssr-plus'
time: package/proxy-bundle-ssr-plus/compile#0.12#0.04#0.17
    ERROR: package/proxy-bundle-ssr-plus failed to build.
make[1]: *** [package/Makefile:255: package/proxy-bundle-ssr-plus/compile] Error 1
make[1]: Leaving directory '/tmp/pw'
make: *** [/tmp/pw/include/toplevel.mk:272: package/proxy-bundle-ssr-plus/compile] Error 2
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
tmp/.config-package.in:163991:	symbol PACKAGE_qt5base-gui depends on BUILD_qt5base-gui_OPENGL_OPENGLES2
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
 make[2] -C package/libs/openssl compile
 make[2] -C package/libs/zlib compile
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
 make[2] -C feeds/packages/utils/yq compile
 make[2] -C feeds/packages/libs/gnutls compile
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

## log-dep-shadowsocksr-libev.txt 尾部 30 行
```
make[2]: Entering directory '/tmp/pw/scripts/config'
make[2]: 'conf' is up to date.
make[2]: Leaving directory '/tmp/pw/scripts/config'
 make[1] package/feeds/small/shadowsocksr-libev/compile
 make[2] -C package/utils/lua host-compile
 make[2] -C package/system/apk host-compile
 make[2] -C package/libs/toolchain compile
 make[2] -C feeds/packages/libs/libev compile
 make[2] -C feeds/packages/libs/libsodium compile
 make[2] -C package/libs/openssl compile
 make[2] -C feeds/packages/libs/udns compile
 make[2] -C package/libs/zlib compile
 make[2] -C package/libs/pcre2 compile
 make[2] -C feeds/small/shadowsocksr-libev compile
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
 make[2] -C package/network/services/odhcpd compile
 make[2] -C package/utils/mtd-utils compile
 make[2] -C package/libs/libbpf compile
 make[2] -C package/utils/ucode compile
 make[2] -C package/network/utils/iwinfo compile
 make[2] -C feeds/luci/contrib/package/ucode-mod-html compile
 make[2] -C feeds/luci/contrib/package/ucode-mod-lua compile
 make[2] -C feeds/packages/utils/bash compile
 make[2] -C feeds/packages/net/curl compile
 make[2] -C feeds/packages/lang/ruby host-compile
 make[2] -C package/libs/udebug compile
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
 make[2] -C package/network/utils/iptables compile
 make[2] -C package/network/utils/iproute2 compile
 make[2] -C feeds/packages/libs/gnutls compile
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
