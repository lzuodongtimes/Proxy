#!/bin/sh
# subs-check 精简版管理脚本（在光猫 / OpenWrt 上以 root 运行）
#   sh subs-check.sh              交互菜单：1 安装 / 2 卸载 / 0 退出
#   sh subs-check.sh install      直接安装（安装目录 /subs-check，装完删除压缩包）
#   sh subs-check.sh uninstall    直接卸载（停服务、取消自启、清目录与 /tmp 残留）
set -e

INSTALL_DIR="/subs-check"
MANAGE_SCRIPT="$INSTALL_DIR/subs-check.sh"
DIR="$(cd "$(dirname "$0")" && pwd)"

need_root() {
  if [ "$(id -u)" != "0" ]; then
    echo "请用 root 运行：sh $0"
    exit 1
  fi
}

cleanup_pkg() {
  # 仅当从解压目录运行时才清理安装包；在 /subs-check 里跑 subs-check.sh 时不动自己
  [ "$DIR" = "$INSTALL_DIR" ] && return 0
  PKG_PARENT="$(dirname "$DIR")"
  cd /tmp 2>/dev/null || cd /
  for f in "$DIR" "$PKG_PARENT/subs-check-lean.tar.gz" "$PKG_PARENT"/subs-check-lean*.tar.gz /tmp/subs-check-lean*.tar.gz; do
    if [ -e "$f" ] && [ "$f" != "/" ] && [ "$f" != "$INSTALL_DIR" ]; then
      rm -rf "$f"
      echo ">>> 已删除：$f"
    fi
  done
}

# 无论选 1 安装 / 2 卸载 / 0 退出，还是中途报错退出，只要是从解压目录运行，
# 都在脚本退出前清理 /tmp 里的安装包与解压目录，避免 tmpfs 占用让内存显示偏高。
# 从 /subs-check 目录运行时 cleanup_pkg 会直接返回，不会删掉安装好的自己。
trap 'cleanup_pkg 2>/dev/null || true' EXIT

do_install() {
  need_root
  if [ "$DIR" = "$INSTALL_DIR" ]; then
    # 已经装在 /subs-check 里，这里只能重启服务；重装请重新下载压缩包
    if [ -f /etc/init.d/subs-check ]; then
      /etc/init.d/subs-check enable
      if ! /etc/init.d/subs-check restart 2>/dev/null; then
        /etc/init.d/subs-check start
      fi
      echo "subs-check 已安装，已重启服务；卸载可选 2 或执行 sh $MANAGE_SCRIPT uninstall"
      exit 0
    fi
    echo "找不到安装模板，请重新下载压缩包解压后再安装"
    exit 1
  fi
  [ -x /etc/rc.common ] || { echo "未检测到 /etc/rc.common，本脚本只适用于 OpenWrt/ImmortalWrt"; exit 1; }
  [ -f "$DIR/subs-check" ] || { echo "找不到 $DIR/subs-check，请先完整解压压缩包再运行"; exit 1; }

  mkdir -p "$INSTALL_DIR"
  if [ "$DIR" != "$INSTALL_DIR" ]; then
    cp -f "$DIR/subs-check" "$INSTALL_DIR/subs-check"
  fi
  chmod 755 "$INSTALL_DIR/subs-check"

  if [ -f "$INSTALL_DIR/config.yaml" ]; then
    if [ "$DIR" != "$INSTALL_DIR" ] && [ -f "$DIR/config.yaml" ]; then
      echo ">>> 保留已有配置：$INSTALL_DIR/config.yaml"
      echo ">>> 新版默认配置另存为：$INSTALL_DIR/config.yaml.new"
      cp -f "$DIR/config.yaml" "$INSTALL_DIR/config.yaml.new"
    fi
    # 精简版无 Sub-Store：旧配置若带 sub-store-port（如 8299），会去连 127.0.0.1:8299 报错且 base64.txt 不生成。
    # 自动把它清空，避免老用户升级后踩坑；用 grep 判断是否非空再 sed，避免误动注释行。
    if grep -Eq '^[[:space:]]*sub-store-port:[[:space:]]*[^"[:space:]].*' "$INSTALL_DIR/config.yaml" \
       || grep -Eq '^[[:space:]]*sub-store-port:[[:space:]]*"[^"]' "$INSTALL_DIR/config.yaml"; then
      sed -i 's/^[[:space:]]*sub-store-port:.*/sub-store-port: ""/' "$INSTALL_DIR/config.yaml"
      echo ">>> 已自动清空旧配置里的 sub-store-port（精简版无需 Sub-Store，留空避免 8299 连接报错）"
    fi
  else
    cp -f "$DIR/config.yaml" "$INSTALL_DIR/config.yaml"
    chmod 600 "$INSTALL_DIR/config.yaml"
    echo ">>> 已写入默认配置：$INSTALL_DIR/config.yaml"
    echo ">>> 请务必修改其中的 sub-urls（订阅链接）；api-key 留空=免登录；sub-store-port 保持留空 \"\""
  fi

  cp -f "$DIR/README.md" "$INSTALL_DIR/README.md" 2>/dev/null || true

  # 保存管理脚本，以后可直接 `/subs-check/subs-check.sh` 选 2 卸载
  if [ "$DIR" != "$INSTALL_DIR" ]; then
    cp -f "$0" "$MANAGE_SCRIPT" 2>/dev/null || true
    chmod 755 "$MANAGE_SCRIPT" 2>/dev/null || true
  fi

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
  echo "面板：http://$LAN_IP:8199/admin  （默认留空免登录，打开即可用；要加密码在 config.yaml 填 api-key）"
  echo "小火箭/通用 base64 订阅：http://$LAN_IP:8199/base64.txt"
  echo "Clash/mihomo 节点表（proxy-provider）：http://$LAN_IP:8199/all.yaml"
  echo "日志：/tmp/subs-check.log   输出：/tmp/subs-check-output"
  echo "小内存优化：启动脚本已设 GOMEMLIMIT=150MiB，config 已按低内存调优（详见 README）"
  echo "以后卸载：sh $MANAGE_SCRIPT 选 2"
  echo "========================================="
  echo ""
  # 临时包清理统一交给 EXIT trap，覆盖安装/卸载/退出全部路径
}

do_uninstall() {
  need_root
  echo ">>> 正在停止并卸载 subs-check..."
  if [ -f /etc/init.d/subs-check ]; then
    /etc/init.d/subs-check stop 2>/dev/null || true
    /etc/init.d/subs-check disable 2>/dev/null || true
  fi
  cd /tmp 2>/dev/null || cd /
  # 只删除本程序自己创建的文件，不碰系统/其他插件的任何文件
  rm -rf "$INSTALL_DIR" /etc/init.d/subs-check
  rm -rf /tmp/subs-check.log /tmp/subs-check.log.* /tmp/subs-check-gin.log /tmp/subs-check-gin.log.*
  rm -rf /tmp/subs-check-output /tmp/subs-check-lean /tmp/subs-check-lean*.tar.gz
  # 清掉可能遗留的旧配置目录（仅当里面是本程序 config.yaml 时）
  if [ -f /etc/subs-check/config.yaml ]; then
    rm -rf /etc/subs-check
  fi
  echo ">>> 卸载完成：只删除了 /subs-check、/etc/init.d/subs-check 和本程序在 /tmp 的日志/输出，其他程序未受影响"
}

case "${1:-menu}" in
  install|1)
    do_install
    ;;
  uninstall|2)
    do_uninstall
    ;;
  menu)
    need_root
    echo "subs-check 精简版管理"
    echo "  1) 安装（装到 /subs-check 并设为开机自启）"
    echo "  2) 卸载（停止服务并删除程序、配置、启动脚本和 /tmp 残留）"
    echo "  0) 退出"
    printf "请输入选项 [1/2/0]: "
    read -r choice || choice=0
    case "$choice" in
      1) do_install ;;
      2) do_uninstall ;;
      *) echo "已退出" ;;
    esac
    ;;
  *)
    echo "用法: sh $0 [install|uninstall]"
    exit 1
    ;;
esac
