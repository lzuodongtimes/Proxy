#!/bin/bash
# G100S FCM 线：逻辑同 scripts/build-packages.sh，仅系统级依赖与 kmod 列表按 FCM 固件裁剪。
# FCM 固件自带 kmod-npu-tun（替代 kmod-tun）：KMOD_DROP 剔除 kmod-tun，
# KMODS_OVERRIDE 保留可编译的 kmod-npu-tun（设备已存在时 postinst 不覆盖）。
# 其余逻辑改动一律改 build-packages.sh，别在这里复制一份。
SYS_DEPS_OVERRIDE="+luci-base +luci-compat +luci-lib-jsonc +kmod-npu-tun +kmod-nft-tproxy +kmod-nft-socket +kmod-inet-diag +kmod-dummy +ip-full +dnsmasq +curl +ca-bundle +jshn +jsonfilter +cgi-io +unzip +coreutils +coreutils-base64 +coreutils-timeout +usign +ucode-mod-digest +ucode-mod-uloop"
KMODS_OVERRIDE="kmod-npu-tun kmod-nft-tproxy kmod-nft-socket kmod-inet-diag kmod-netlink-diag kmod-dummy"
KMOD_DROP="kmod-tun"
export SYS_DEPS_OVERRIDE KMODS_OVERRIDE KMOD_DROP
exec bash "$(cd "$(dirname "$0")" && pwd)/build-packages.sh" "$@"
