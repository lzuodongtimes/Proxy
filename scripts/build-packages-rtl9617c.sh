#!/bin/bash
# RTL9617C 线：走同 scripts/build-packages.sh，只多给系统包裁剪版（裸编译）。
# 差异只有 SYS_DEPS 一项；逻辑改动一律改 build-packages.sh，别在这里复制一份。
# 单文件包：kmod 由主脚本按本线内核内嵌，本线使用标准 kmod-tun，不设 KMOD_DROP。
# v3（2026-12-24）：整合包改成 apk mkpkg 直装装配，不再依赖 kconfig 元包符号。
SYS_DEPS_OVERRIDE="+luci-base +kmod-tun +kmod-nft-tproxy +kmod-inet-diag +ip-full +dnsmasq +curl +ca-bundle +jshn +jsonfilter +cgi-io +coreutils +coreutils-timeout +usign +ucode-mod-digest +ucode-mod-uloop"
export SYS_DEPS_OVERRIDE
exec bash "$(cd "$(dirname "$0")" && pwd)/build-packages.sh" "$@"
