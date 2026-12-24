#!/bin/bash
# G100S FerroOS 线：走同 scripts/build-packages.sh，但系统包与 kmod 列表按 Heroicus 固件裁剪。
# 固件侧 ABI 差异警示：面板默认拉 kmod-tun（改用自带 kmod-npu-tun）：KMODS_OVERRIDE 不含 tun，
# KMOD_DROP 声明本线不装/不内嵌 kmod-tun，彻底不从在线源求解。
# 其余逻辑改动一律改 build-packages.sh，别在这里复制一份。
# v3（2026-12-24）：整合包改成 apk mkpkg 直装装配，不再依赖 kconfig 元包符号。
SYS_DEPS_OVERRIDE="+luci-base +luci-compat +luci-lib-jsonc +kmod-npu-tun +kmod-nft-tproxy +kmod-nft-socket +kmod-inet-diag +kmod-dummy +ip-full +dnsmasq +curl +ca-bundle +jshn +jsonfilter +cgi-io +unzip +coreutils +coreutils-base64 +coreutils-timeout +usign +ucode-mod-digest +ucode-mod-uloop"
KMODS_OVERRIDE="kmod-nft-tproxy kmod-nft-socket kmod-inet-diag kmod-netlink-diag kmod-dummy"
KMOD_DROP="kmod-tun"
export SYS_DEPS_OVERRIDE KMODS_OVERRIDE KMOD_DROP
exec bash "$(cd "$(dirname "$0")" && pwd)/build-packages.sh" "$@"
