#!/usr/bin/env bash
# 编译 subs-check 精简版（去掉内嵌 Node.js / Sub-Store，自带 base64.txt 导出）
# 环境变量：
#   SRC             上游源码目录（若已存在 .git 快照则跳过克隆，防上游删库续编）
#   SUBS_CHECK_REF  上游 beck-8/subs-check 的分支 / 标签 / 提交，默认 master
#   ARCH            目标架构 arm64（光猫）或 amd64，默认 arm64
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="${SRC:-/tmp/subs-check-src}"
DIST="${DIST:-$PWD/dist}"
REF="${SUBS_CHECK_REF:-master}"
ARCH="${ARCH:-arm64}"
TAG="subs-check-lean-${ARCH}"
OWNER="lzuodongtimes"
REPO="Proxy"
DOWNLOAD_URL="https://github.com/${OWNER}/${REPO}/releases/download/${TAG}/subs-check-lean-${ARCH}.tar.gz"

case "$ARCH" in
  arm64|amd64) ;;
  *) echo "::error::ARCH 只支持 arm64 / amd64，收到: $ARCH"; exit 1 ;;
esac

echo "=== 1. 准备上游源码 beck-8/subs-check @ ${REF}"
if [ -d "$SRC/.git" ]; then
  echo "$SRC 已存在源码快照，跳过克隆"
else
  rm -rf "$SRC"
  git init -q "$SRC"
  git -C "$SRC" remote add origin https://github.com/beck-8/subs-check.git
  if git -C "$SRC" fetch -q --depth=1 origin "$REF" 2>/dev/null; then
    git -C "$SRC" checkout -q FETCH_HEAD
  else
    SHA="$(git ls-remote https://github.com/beck-8/subs-check.git | awk '{print $1}' | grep -i "^${REF}" | head -1 || true)"
    [ -n "$SHA" ] || { echo "::error::上游找不到 ref: $REF"; exit 1; }
    git -C "$SRC" fetch -q --depth=1 origin "$SHA"
    git -C "$SRC" checkout -q FETCH_HEAD
  fi
fi
COMMIT="$(git -C "$SRC" rev-parse --short HEAD)"
# 浅克隆通常没有 tag，先看 REF 是否就是 tag，否则取上游最新 tag 作为版本号
if git ls-remote --tags https://github.com/beck-8/subs-check.git "refs/tags/${REF}" 2>/dev/null | grep -q .; then
  VERSION="$REF"
elif git -C "$SRC" describe --tags --abbrev=0 >/dev/null 2>&1; then
  VERSION="$(git -C "$SRC" describe --tags --abbrev=0)"
else
  VERSION="$(git ls-remote --tags --sort=-v:refname https://github.com/beck-8/subs-check.git 2>/dev/null | awk -F/ '{print $NF}' | grep -v '\^{}' | grep -E '^v?[0-9]' | head -1 || true)"
  [ -n "$VERSION" ] || VERSION="unknown"
fi
echo "上游版本: ${VERSION} (${COMMIT})"

echo "=== 2. 置空内嵌资源（Node.js / Sub-Store），只保留 ACL4SSR 覆写 yaml"
for f in node_linux_arm64.zst node_linux_amd64.zst sub-store.bundle.js.zst; do
  : > "$SRC/assets/$f"
done
ls -l "$SRC/assets/"*.zst

echo "=== 3. 打精简版补丁（app.go / sub_run.go / save.go + v2ray.go / bandwidth.go）"
cp -f "$SCRIPT_DIR/v2ray.go" "$SRC/save/v2ray.go"
cp -f "$SCRIPT_DIR/v2ray_test.go" "$SRC/save/v2ray_test.go"
cp -f "$SCRIPT_DIR/bandwidth.go" "$SRC/save/bandwidth.go"
cp -f "$SCRIPT_DIR/bandwidth_test.go" "$SRC/save/bandwidth_test.go"
python3 "$SCRIPT_DIR/patcher.py" "$SRC"

echo "=== 4. 跑精简版单测（base64 往返校验 + 带宽单位清洗）"
(
  cd "$SRC"
  go test ./save/ -run 'TestBuildBase64|TestNormalizeBandwidth' -count=1
)

echo "=== 5. 交叉编译 linux/${ARCH}（CGO 关闭，静态二进制）"
PKG_DIR="$DIST/subs-check-lean"
rm -rf "$DIST"
mkdir -p "$PKG_DIR"
(
  cd "$SRC"
  # -tags timetzdata 内嵌 IANA 时区库: 光猫无 /usr/share/zoneinfo 时, TZ=Asia/Shanghai 仍能生效, 日志显示北京时间
  CGO_ENABLED=0 GOOS=linux GOARCH="$ARCH" go build -trimpath -tags timetzdata \
    -ldflags "-s -w -X main.Version=${VERSION}-lean -X main.CurrentCommit=${COMMIT}" \
    -o "$PKG_DIR/subs-check" .
)
file "$PKG_DIR/subs-check"
ls -lh "$PKG_DIR/subs-check"

echo "=== 6. 组装安装包（二进制 + 配置 + procd 启动脚本 + subs-check.sh + README）"
cp -f "$SCRIPT_DIR/rootfs/subs-check.sh" "$PKG_DIR/subs-check.sh"
cp -f "$SCRIPT_DIR/rootfs/subs-check.init" "$PKG_DIR/subs-check.init"
cp -f "$SCRIPT_DIR/rootfs/config.yaml" "$PKG_DIR/config.yaml"
cp -f "$SCRIPT_DIR/rootfs/README.md" "$PKG_DIR/README.md"
# 统一转 LF：Windows 提交若带 CRLF，BusyBox ash 会把 set -e 读成 set -e\r 并报 illegal option
find "$PKG_DIR" -maxdepth 1 -type f \( -name '*.sh' -o -name '*.init' -o -name '*.yaml' -o -name '*.md' \) -exec sed -i 's/\r$//' {} +
chmod 755 "$PKG_DIR/subs-check.sh"

TARBALL="$DIST/subs-check-lean-${ARCH}.tar.gz"
tar --owner=0 --group=0 -czf "$TARBALL" -C "$DIST" subs-check-lean
(
  cd "$DIST"
  sha256sum "subs-check-lean-${ARCH}.tar.gz" > "subs-check-lean-${ARCH}.tar.gz.sha256"
)
ls -lh "$DIST"

echo "=== 7. 生成 Release 说明（含安装方法与订阅地址）"
{
  echo "# subs-check 精简版（${ARCH}，光猫专用）"
  echo
  echo "- 上游版本：\`${VERSION}\`（提交 \`${COMMIT}\`）"
  echo "- 目标架构：\`linux/${ARCH}\`（静态链接，CGO 关闭；光猫 / OpenWrt 直接可跑）"
  echo "- Release 资产：\`subs-check-lean-${ARCH}.tar.gz\` 及 \`.sha256\`；包内文件：\`subs-check\`（程序）、\`subs-check.sh\`（一键安装脚本）、\`config.yaml\`（默认配置）、\`subs-check.init\`（procd 启动脚本）、\`README.md\`"
  echo
  tail -n +2 "$SCRIPT_DIR/rootfs/README.md"
  echo
  echo "## 精简版说明"
  echo
  echo "- 已移除：内嵌 Node.js、Sub-Store（:8299 页面没了），不再生成依赖 Sub-Store 的 \`mihomo.yaml\`；"
  echo "- 已补回：\`base64.txt\`（支持 ss / vmess / vless / trojan / hysteria2 / hysteria / tuic / anytls 等分享链接）；"
  echo "- \`sub-store-port\` 无论怎么填都会被自动忽略；"
  echo "- 日志与检测结果默认都写 \`/tmp\` 内存盘，不写 NAND；"
  echo "- hysteria / hysteria2 节点的带宽字段会在保存前自动规范化：\`11 Mbps\` / \`20Mb/s\` / \`1Gbps\` → \`11\` / \`20\` / \`1\`，all.yaml / base64.txt / gist 输出均为纯数字，避免 PassWall 等下游写 sing-box up_mbps 时校验失败；"
  echo "- 上游若新增了本补丁未覆盖的协议，导出时该协议节点会被跳过并在日志里打一条 WARN（其余协议照常导出）。"
} > "$DIST/release-notes.md"
echo "release notes: $DIST/release-notes.md"
cat "$DIST/release-notes.md"
