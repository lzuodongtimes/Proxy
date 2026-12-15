#!/usr/bin/env bash
# 编译 subs-check 精简版（去掉内嵌 Node.js / Sub-Store，自带 base64.txt 导出）
# 环境变量：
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

echo "=== 1. 拉取最新上游源码 beck-8/subs-check @ ${REF}"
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

echo "=== 3. 打精简版补丁（app.go / sub_run.go / save.go + v2ray.go）"
cp -f "$SCRIPT_DIR/v2ray.go" "$SRC/save/v2ray.go"
cp -f "$SCRIPT_DIR/v2ray_test.go" "$SRC/save/v2ray_test.go"
python3 "$SCRIPT_DIR/patcher.py" "$SRC"

echo "=== 4. 跑 base64 订阅生成测试（往返用 mihomo 解析器校验）"
(
  cd "$SRC"
  go test ./save/ -run TestBuildBase64 -count=1
)

echo "=== 5. 交叉编译 linux/${ARCH}（CGO 关闭，静态二进制）"
PKG_DIR="$DIST/subs-check-lean"
rm -rf "$DIST"
mkdir -p "$PKG_DIR"
(
  cd "$SRC"
  CGO_ENABLED=0 GOOS=linux GOARCH="$ARCH" go build -trimpath \
    -ldflags "-s -w -X main.Version=${VERSION}-lean -X main.CurrentCommit=${COMMIT}" \
    -o "$PKG_DIR/subs-check" .
)
file "$PKG_DIR/subs-check"
ls -lh "$PKG_DIR/subs-check"

echo "=== 6. 组装安装包（二进制 + 配置 + procd 启动脚本 + install.sh + README）"
cp -f "$SCRIPT_DIR/rootfs/install.sh" "$PKG_DIR/install.sh"
cp -f "$SCRIPT_DIR/rootfs/subs-check.init" "$PKG_DIR/subs-check.init"
cp -f "$SCRIPT_DIR/rootfs/config.yaml" "$PKG_DIR/config.yaml"
cp -f "$SCRIPT_DIR/rootfs/README.md" "$PKG_DIR/README.md"
chmod 755 "$PKG_DIR/install.sh"

TARBALL="$DIST/subs-check-lean-${ARCH}.tar.gz"
tar --owner=0 --group=0 -czf "$TARBALL" -C "$DIST" subs-check-lean
(
  cd "$DIST"
  sha256sum "subs-check-lean-${ARCH}.tar.gz" > "subs-check-lean-${ARCH}.tar.gz.sha256"
)
ls -lh "$DIST"

echo "=== 7. 生成 Release 说明（含安装方法与订阅地址）"
cat > "$DIST/release-notes.md" <<EOF
# subs-check 精简版（${ARCH}，光猫专用）

官方 [beck-8/subs-check](https://github.com/beck-8/subs-check) 的瘦身版：去掉内嵌 Node.js 24 + Sub-Store（二进制从 116MB 降到约 70MB），保留节点检测、测速、Web 控制面板、mihomo 内核，程序自带把节点转成分享链接并生成 \`base64.txt\` 的能力（小火箭可用）。

- 上游版本：\`${VERSION}\`（提交 \`${COMMIT}\`）
- 目标架构：\`linux/${ARCH}\`（静态链接，CGO 关闭；光猫 / OpenWrt 直接可跑）
- 本包文件：\`subs-check\`（程序）、\`install.sh\`（一键安装脚本）、\`config.yaml\`（默认配置）、\`subs-check.init\`（procd 启动脚本）、\`README.md\`

## 安装方法

SSH 登录光猫（root）执行一条命令：自动下载、解压、安装到 \`/subs-check\`、注册开机自启，安装完自动删除压缩包。

\`\`\`sh
cd /tmp && wget -q ${DOWNLOAD_URL} -O subs-check-lean-${ARCH}.tar.gz && tar -xzf subs-check-lean-${ARCH}.tar.gz && sh subs-check-lean/install.sh
\`\`\`

若 wget 不支持 https，可用 curl：

\`\`\`sh
cd /tmp && curl -fL -o subs-check-lean-${ARCH}.tar.gz ${DOWNLOAD_URL} && tar -xzf subs-check-lean-${ARCH}.tar.gz && sh subs-check-lean/install.sh
\`\`\`

## 安装后的配置与地址

- 配置文件：\`/subs-check/config.yaml\`
  - \`sub-urls\`：填你的订阅链接（可多条）
  - \`api-key\`：Web 面板登录密钥，默认 \`change-me-please\`，**请改掉**
  - 改完保存自动生效，或执行 \`/etc/init.d/subs-check restart\`
- Web 控制面板：\`http://光猫IP:8199/admin\`（输入 api-key，可网页改配置、手动触发检测、看日志和结果）
- 订阅地址：
  - 小火箭 / v2rayN / NekoBox 等通用：**\`http://光猫IP:8199/base64.txt\`**
  - Clash / mihomo / OpenClash（proxy-provider 节点表）：**\`http://光猫IP:8199/all.yaml\`**
- 日志在 \`/tmp/subs-check.log\`；检测结果在 \`/tmp/subs-check-output/\`（日志和结果都放内存盘，不写 NAND）
- 服务控制：\`/etc/init.d/subs-check start|stop|restart\`
- 卸载：\`/etc/init.d/subs-check stop && /etc/init.d/subs-check disable && rm -rf /subs-check /etc/init.d/subs-check\`

## 精简版说明

- 已移除：内嵌 Node.js、Sub-Store（:8299 页面没了），不再生成依赖 Sub-Store 的 \`mihomo.yaml\`；
- 已补回：\`base64.txt\`（支持 ss / vmess / vless / trojan / hysteria2 / hysteria / tuic / anytls 等分享链接）；
- \`sub-store-port\` 无论怎么填都会被自动忽略；
- 上游若新增了本补丁未覆盖的协议，导出时该协议节点会被跳过并在日志里打一条 WARN（其余协议照常导出）。
EOF
echo "release notes: $DIST/release-notes.md"
cat "$DIST/release-notes.md"
