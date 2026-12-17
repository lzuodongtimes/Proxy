#!/bin/bash
# ZWRT 线：与 an758x 构建逻辑完全一致，统一走 scripts/build-packages.sh。
# （此前两个文件是逐字节复制体，修一个忘一个；现在只维护一份，别再复制。）
exec bash "$(cd "$(dirname "$0")" && pwd)/build-packages.sh" "$@"