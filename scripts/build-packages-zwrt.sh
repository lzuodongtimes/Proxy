#!/bin/bash
# ZWRT 线：与 an758x 构建逻辑完全一致，统一走 scripts/build-packages.sh。
# （此前两个文件是逐字节复制体，修一个忘一个；现在只维护一份，别再复制。）
# 单文件包：匹配本线内核的 kmod 由主脚本内嵌进 proxy-bundle-*.apk，安装时自动释放；
# 本线使用标准 kmod-tun，无需 KMOD_DROP。
# v3（2026-12-24）：整合包改成 apk mkpkg 直装装配，不再依赖 kconfig 元包符号。
exec bash "$(cd "$(dirname "$0")" && pwd)/build-packages.sh" "$@"
