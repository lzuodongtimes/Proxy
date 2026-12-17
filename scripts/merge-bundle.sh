#!/bin/bash
# 整合包合并脚本（放 $(TOPDIR)/merge-bundle.sh，供元包 install 配方以
# "sh merge-bundle.sh <合并清单> <DEST>" 调用）。
#
# 为什么放这里而不是写在 Makefile 配方里：
# BuildPackage 的 $(eval) 会把 install 配方展开两次，配方里写 shell 循环的
# $$d / $$$$ 会被 make 吃掉一半（实测 $$src 会变成 "rc"，六个包全挂）。
# 这个脚本是独立文件，内部 shell 变量不受 make 展开影响；配方只传两个单 $ 参数。
#
# 用法: sh merge-bundle.sh <合并清单文件> <DEST>
# 清单格式: <源> <目标相对路径>
#   src 格式（自动识别）:
#     ipkg-aarch64_cortex-a53/sing-box   -> $(BUILD_DIR)/sing-box*/$src/
#     ipkg/sing-box                      -> $(BUILD_DIR)/sing-box*/ipkg-*/sing-box/
#     pkgs/openclash.apk                 -> $(BIN_DIR)/packages/$src（旧 ipk 时代遗留）
#     本机 apk 文件（绝对/相对路径）    -> 直接从 apk 包里抽数据段
set -eu

[ "$#" -eq 2 ] || { echo "用法: sh merge-bundle.sh <合并清单> <DEST>" >&2; exit 1; }
LIST="$1"
DEST="$2"
TOP="$PWD"
BUILD_DIR="$TOP/build_dir"

[ -f "$LIST" ] || { echo "合并清单不存在: $LIST" >&2; exit 1; }
[ -d "$DEST" ] || { echo "DEST 不存在: $DEST" >&2; exit 1; }

find_idir() {
  # $1 = 包名；找到 <包名目录>/ipkg-*/<包名> 这一层（IDIR 布局，坑 #6）。
  # 兼容带版本号的目录（如 mihomo-1.19.12）。新布局默认不带版本目录，路径正好也在匹配集里。
  find "$BUILD_DIR" -maxdepth 4 -type d \( -path "*/$1/ipkg-*/$1" -o -path "*/ipkg-*/$1" \) 2>/dev/null | head -1
}

C=0
while read -r src dst; do
  case "$src" in ''|\#*) continue ;; esac
  [ -n "${dst:-}" ] || { echo "合并清单行缺目标路径: $src" >&2; exit 1; }
  case "$dst" in /*|*..*) echo "非法目标路径: $dst" >&2; exit 1 ;; esac

  srctop=${src#ipkg-*/}
  srctop=${srctop#ipkg/}
  pkg=${srctop%%/*}

  case "$src" in
    *.apk)
      P="$src"
      [ -e "$P" ] || P="$TOP/${src#pkgs/}"
      [ -e "$P" ] || P="$TOP/$src"
      [ -e "$P" ] || P="$BUILD_DIR/$src"
      if [ ! -e "$P" ]; then
        P=$(find "$BUILD_DIR" -type f -name "${pkg}_*.apk" -o -type f -name "${pkg}*.apk" 2>/dev/null | head -1)
      fi
      [ -n "$P" ] && [ -f "$P" ] || { echo "找不到 apk: $src" >&2; exit 1; }
      OUTD="$DEST/${dst%/*}"
      [ "$OUTD" = "$DEST" ] && OUTD="$DEST"
      mkdir -p "$OUTD"
      if python3 - "$P" "$DEST" "$dst" <<'PY'
import re, sys, zlib
p, dest, dst = sys.argv[1:4]
raw = open(p, 'rb').read()
idx = raw.find(b'ADBd')
if idx < 0:
    sys.exit('apk 里找不到 ADBd 段: ' + p)
seg = zlib.decompress(raw[idx+4:], -15)  # raw deflate；zlib.decompress 不收负值时改用 decompressobj
PY
      then
        :
      else
        python3 - "$P" "$DEST" "$dst" <<'PY'
import os, re, sys, zlib
p, dest, dst = sys.argv[1:4]
raw = open(p, 'rb').read()
idx = raw.find(b'ADBd')
if idx < 0:
    sys.exit('apk 里找不到 ADBd 段: ' + p)
d = zlib.decompressobj(-15)
seg = d.decompress(raw[idx+4:])
pos = 0
def need(n):
    global pos
    if pos + n > len(seg):
        sys.exit('ADBd 段越界: ' + p)
def read_blob():
    global pos
    need(2); ln = seg[pos] | (seg[pos+1] << 8); pos += 2
    need(ln); s = seg[pos:pos+ln]; pos += ln
    return s
names = []
for _ in range(4):
    names.append(read_blob().decode('utf-8', 'replace'))
nfiles = seg[pos] | (seg[pos+1] << 8); pos += 2
for _ in range(nfiles):
    nm = read_blob().decode('utf-8', 'replace')
    off = int.from_bytes(seg[pos:pos+4], 'little'); pos += 4
    sz  = int.from_bytes(seg[pos:pos+4], 'little'); pos += 4
    sz2 = int.from_bytes(seg[pos:pos+4], 'little'); pos += 4
    off2 = int.from_bytes(seg[pos:pos+4], 'little'); pos += 4
    mode = int.from_bytes(seg[pos:pos+2], 'little'); pos += 2
    if nm == 'ADB.dgst':
        continue
    rp = nm.lstrip('./')
    want = dst.lstrip('./')
    if rp == want:
        out = os.path.join(dest, rp)
        os.makedirs(os.path.dirname(out), exist_ok=True)
        data = seg[off:off+sz2]
        with open(out, 'wb') as f:
            f.write(data)
        os.chmod(out, mode & 0o7777)
        print('  <- %s %s (%d 字节)' % (os.path.basename(p), rp, sz2))
        sys.exit(0)
sys.exit('apk 里没有 %s: %s' % (dst, p))
PY
      fi
      ;;
    *)
      IDIR=$(find_idir "$pkg")
      [ -n "$IDIR" ] && [ -d "$IDIR/$src" ] || { echo "没有编译产物，跳过: $src" >&2; echo "$(basename "$DEST") 缺料:$src" >> /tmp/failed.txt; continue; }
      OUTD="$DEST/${dst%/*}"
      [ "$OUTD" = "$DEST" ] && OUTD="$DEST"
      mkdir -p "$OUTD"
      cp -fpR "$IDIR/$src/." "$OUTD/"
      echo "  <- $pkg $dst ($(find "$IDIR/$src" -type f | wc -l) 个文件)"
      ;;
  esac
  C=$((C+1))
done < "$LIST"

echo "合并 $C 项 -> $DEST"

# 缺料去重后记一笔（install 配方会展开两次、脚本跑两遍，防重复行；basename 自带 proxy-bundle- 前缀）
if [ -f /tmp/failed.txt ]; then
  uniq=$(sort -u /tmp/failed.txt)
  printf '%s\n' "$uniq" > /tmp/failed.txt
fi