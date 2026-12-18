#!/bin/bash
# 加固 libffi InstallDev：修复 python3 ffi.h 缺失导致的编译失败。
# 源码结构会变，libffi Makefile 可能在源码树或 feed 里；逐个探测，命中才加固，绝不中断构建。
set -euo pipefail
cd /tmp/pw

python3 - <<'PY'
import os
candidates = [
    "package/libs/libffi/Makefile",
    "feeds/packages/libs/libffi/Makefile",
    "package/feeds/packages/libffi/Makefile",
]
p = next((f for f in candidates if os.path.isfile(f)), None)
if p is None:
    print("未找到 libffi Makefile, 可能已改由 feed 提供, 跳过加固")
    raise SystemExit(0)
lines = open(p, encoding="utf-8", errors="replace").read().splitlines(True)
hit = next((i for i, l in enumerate(lines) if "GNU_TARGET_NAME)*/fficonfig.h" in l), None)
if hit is None:
    print("libffi InstallDev 无硬编码 fficonfig.h 拷贝行, 跳过加固:", p)
elif hit == 0 or "$(CP)" not in lines[hit - 1]:
    print("libffi InstallDev 结构与预期不同, 跳过加固以免破坏:", p)
else:
    repl = "\tsh -c 'cp -fpR \"$(PKG_BUILD_DIR)\"/*/fficonfig.h \"$(1)/usr/include/\" 2>/dev/null || true'\n"
    lines[hit - 1:hit + 2] = [repl]
    open(p, "w", encoding="utf-8").write("".join(lines))
    print("已把硬编码拷贝改成容错 glob:", p)
PY
echo "--- libffi 加固检查完成"
