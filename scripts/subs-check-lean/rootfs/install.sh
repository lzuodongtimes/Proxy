#!/bin/sh
# subs-check 精简版一键安装脚本（在光猫 / OpenWrt 上以 root 运行）
# 安装目录：/subs-check
# 安装完成后自动删除解压目录和压缩包
set -e

INSTALL_DIR="/subs-check"
DIR="$(cd "$(dirname "$0")" && pwd)"

if [ "$(id -u)" != "0" ]; then
  echo "请用 root 运行：sh $0"
  exit 1
fi

[ -x /etc/rc.common ] || { echo "未检测到 /etc/rc.common，本脚本只适用于 OpenWrt/ImmortalWrt"; exit 1; }

mkdir -p "$INSTALL_DIR"
cp -f "$DIR/subs-check" "$INSTALL_DIR/subs-check"
chmod 755 "$INSTALL_DIR/subs-check"

if [ -f "$INSTALL_DIR/config.yaml" ]; then
  echo ">>> 保留已有配置：$INSTALL_DIR/config.yaml"
  echo ">>> 新版默认配置另存为：$INSTALL_DIR/config.yaml.new"
  cp -f "$DIR/config.yaml" "$INSTALL_DIR/config.yaml.new"
else
  cp -f "$DIR/config.yaml" "$INSTALL_DIR/config.yaml"
  chmod 600 "$INSTALL_DIR/config.yaml"
  echo ">>> 已写入默认配置：$INSTALL_DIR/config.yaml"
  echo ">>> 请务必修改其中的 sub-urls（订阅链接）和 api-key（Web 面板密码）"
fi

cp -f "$DIR/README.md" "$INSTALL_DIR/README.md" 2>/dev/null || true

cp -f "$DIR/subs-check.init" /etc/init.d/subs-check
chmod 755 /etc/init.d/subs-check
/etc/init.d/subs-check enable
if ! /etc/init.d/subs-check restart 2>/dev/null; then
  /etc/init.d/subs-check start
fi

LAN_IP="$(uci -q get network.lan.ipaddr 2>/dev/null || true)"
[ -n "$LAN_IP" ] || LAN_IP="光猫IP"
echo ""
echo "================ 安装完成 ================"
echo "程序：$INSTALL_DIR/subs-check"
echo "配置：$INSTALL_DIR/config.yaml（改完自动生效，也可 /etc/init.d/subs-check restart）"
echo "面板：http://$LAN_IP:8199/admin  （API 密钥 = 配置里的 api-key，默认 change-me-please）"
echo "小火箭/通用 base64 订阅：http://$LAN_IP:8199/base64.txt"
echo "Clash/mihomo 节点表（proxy-provider）：http://$LAN_IP:8199/all.yaml"
echo "日志：/tmp/subs-check.log   输出：/tmp/subs-check-output"
echo "========================================="
echo ""

# 安装好后删除压缩包和解压目录
PKG_PARENT="$(dirname "$DIR")"
cd /tmp 2>/dev/null || cd /
for f in "$DIR" "$PKG_PARENT/subs-check-lean.tar.gz" "$PKG_PARENT"/subs-check-lean*.tar.gz /tmp/subs-check-lean*.tar.gz; do
  if [ -e "$f" ] && [ "$f" != "/" ]; then
    rm -rf "$f"
    echo ">>> 已删除：$f"
  fi
done