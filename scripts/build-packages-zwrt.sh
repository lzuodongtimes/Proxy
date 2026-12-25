#!/bin/bash
# ZWRT 线 wrapper：统一走 scripts/build-packages.sh。
# v4（2026-12-25）：依赖名去 '+' 前缀；release 不再收集 kmod 散包。
exec bash "$(cd "$(dirname "$0")" && pwd)/build-packages.sh" "$@"
