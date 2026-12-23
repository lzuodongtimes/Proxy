#!/bin/bash
# G100S FerroOS 线：逻辑同 scripts/build-packages.sh，仅系统级依赖与 kmod 列表按 Heroicus 固件裁剪。
# 固件零 ABI 漂移策略剔除 kmod-tun（改用自带 kmod-npu-tun）：KMODS_OVERRIDE 不选 tun，
# KMOD_DROP 让主脚本既不把面板 Depends 里的 kmod-tun 写进包依赖，也不内嵌它。
# 其余逻辑改动一律改 build-packages.sh，别在这里复制一份。
SYS_DEPS_OVERRIDE="+luci-base +luci-compat +luci-lib-jsonc +kmod-npu-tun +kmod-nft-tproxy +kmod-nft-socket +kmod-inet-diag +kmod-dummy +ip-full +dnsmasq +curl +ca-bundle +jshn +jsonfilter +cgi-io +unzip +coreutils +coreutils-base64 +coreutils-timeout +usign +ucode-mod-digest +ucode-mod-uloop"
KMODS_OVERRIDE="kmod-nft-tproxy kmod-nft-socket kmod-inet-diag kmod-netlink-diag kmod-dummy"
KMOD_DROP="kmod-tun"
export SYS_DEPS_OVERRIDE KMODS_OVERRIDE KMOD_DROP
exec bash "$(cd "$(dirname "$0")" && pwd)/build-packages.sh" "$@"
