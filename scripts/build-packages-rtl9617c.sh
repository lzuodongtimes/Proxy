#!/bin/bash
# RTL9617C 线：逻辑同 scripts/build-packages.sh，仅系统级依赖列表按 RTL 固件裁剪（更精简）。
# 差异只有 SYS_DEPS 一项；逻辑改动一律改 build-packages.sh，别在这里复制一份。
# 单文件包：kmod 由主脚本按本线内核内嵌，本线使用标准 kmod-tun，不设 KMOD_DROP。
SYS_DEPS_OVERRIDE="+luci-base +kmod-tun +kmod-nft-tproxy +kmod-inet-diag +ip-full +dnsmasq +curl +ca-bundle +jshn +jsonfilter +cgi-io +coreutils +coreutils-timeout +usign +ucode-mod-digest +ucode-mod-uloop"
export SYS_DEPS_OVERRIDE
exec bash "$(cd "$(dirname "$0")" && pwd)/build-packages.sh" "$@"
