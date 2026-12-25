#!/bin/bash
# RTL9617C 线 wrapper：系统依赖裁剪版；逻辑都在 build-packages.sh。
# v4（2026-12-25）：依赖名去 '+' 前缀；release 不再收集 kmod 散包。
SYS_DEPS_OVERRIDE="+luci-base +kmod-tun +kmod-nft-tproxy +kmod-inet-diag +ip-full +dnsmasq +curl +ca-bundle +jshn +jsonfilter +cgi-io +coreutils +coreutils-timeout +usign +ucode-mod-digest +ucode-mod-uloop"
export SYS_DEPS_OVERRIDE
exec bash "$(cd "$(dirname "$0")" && pwd)/build-packages.sh" "$@"
