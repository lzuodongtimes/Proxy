#!/bin/bash
# G100S FCM 线 wrapper：kmod-npu-tun 替代 kmod-tun；逻辑都在 build-packages.sh。
# v4（2026-12-25）：依赖名去 '+' 前缀；release 不再收集 kmod 散包。
SYS_DEPS_OVERRIDE="+luci-base +luci-compat +luci-lib-jsonc +kmod-npu-tun +kmod-nft-tproxy +kmod-nft-socket +kmod-inet-diag +kmod-dummy +ip-full +dnsmasq +curl +ca-bundle +jshn +jsonfilter +cgi-io +unzip +coreutils +coreutils-base64 +coreutils-timeout +usign +ucode-mod-digest +ucode-mod-uloop"
KMODS_OVERRIDE="kmod-npu-tun kmod-nft-tproxy kmod-nft-socket kmod-inet-diag kmod-netlink-diag kmod-dummy"
KMOD_DROP="kmod-tun"
export SYS_DEPS_OVERRIDE KMODS_OVERRIDE KMOD_DROP
exec bash "$(cd "$(dirname "$0")" && pwd)/build-packages.sh" "$@"
