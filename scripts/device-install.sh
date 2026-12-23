#!/bin/sh
# proxy-bundle 设备端一键安装（OpenWrt/ImmortalWrt apk）
# 用法: sh device-install.sh <zwrt|rtl|an758x|g100s|fcm> <panel> [KV]
set -u

LINE=${1:-}
PANEL=${2:-}
KV=${3:-$(uname -r 2>/dev/null || echo unknown)}

if [ -z "$LINE" ] || [ -z "$PANEL" ]; then
  echo '用法: sh device-install.sh <zwrt|rtl|an758x|g100s|fcm> <passwall|passwall2|openclash|nikki|homeproxy> [KV]'
  exit 1
fi

case $LINE in
  zwrt) PREFIX=proxy-orig-zwrt ;;
  rtl) PREFIX=proxy-orig-rtl9617c ;;
  an758x) PREFIX=proxy-orig-an758x ;;
  g100s) PREFIX=proxy-orig-g100s ;;
  fcm|g100s-fcm) PREFIX=proxy-orig-g100s-fcm ;;
  *) echo '未知 line'; exit 1 ;;
esac

case $PANEL in
  passwall|passwall2|openclash|nikki|homeproxy) ;;
  *) echo '未知 panel'; exit 1 ;;
esac

TAG=$PREFIX-$KV
EA=https://github.com/lzuodongtimes/Proxy/releases/expanded_assets/$TAG
WORK=/tmp/proxy-install
mkdir -p $WORK
cd $WORK || exit 1

echo "线=$LINE 面板=$PANEL 内核=$KV tag=$TAG"

fetch() { wget -q -O "$2" "$1" 2>/dev/null; }

ASSETS=
i=1
while [ $i -le 6 ]; do
  if fetch "$EA?r=$i" assets.html && grep -q '\.apk' assets.html; then ASSETS=ok; break; fi
  echo "资产清单为空，重试 $i/6"
  sleep 2
  i=$((i+1))
done
if [ -z "$ASSETS" ]; then
  echo "找不到 release $TAG；该前缀现有 tag："
  fetch https://github.com/lzuodongtimes/Proxy/releases rel.html || true
  grep -oE "$PREFIX-[0-9][A-Za-z0-9._-]*" rel.html 2>/dev/null | sort -u
  echo '可用第三参数指定 KV'
  exit 2
fi

grep -oE '/lzuodongtimes/Proxy/releases/download/[^"]+\.apk' assets.html \
  | sed 's#^/#https://github.com/#' | sort -u > urls.txt
[ -s urls.txt ] || { echo '未解析出 apk 链接'; exit 2; }

BURL=$(grep -E "/proxy-bundle-$PANEL-[^/]+\.apk" urls.txt | sort | tail -1)
if [ -z "$BURL" ]; then
  echo "$TAG 没有 proxy-bundle-$PANEL；现有 bundle："
  grep -oE 'proxy-bundle-[a-z0-9]+-' urls.txt | sort -u
  exit 3
fi

pick_kmod() {
  grep -E "/kmod-$1-[0-9][^/]*\.apk" urls.txt | sort | tail -1
}

LOCAL=
DONE=
dl() {
  u=$1; fn=$(basename "$u")
  if [ ! -s "$fn" ]; then echo "下载 $fn"; fetch "$u" "$fn" || return 1; fi
  LOCAL="$LOCAL $WORK/$fn"
}

dl "$BURL" || exit 4

for k in kmod-tun kmod-npu-tun kmod-nft-tproxy kmod-nft-socket kmod-nft-nat \
         kmod-nft-core kmod-nf-reject kmod-nf-reject6 kmod-inet-diag \
         kmod-netlink-diag kmod-dummy; do
  if apk info -e "$k" >/dev/null 2>&1; then continue; fi
  case " $DONE " in *" $k "*) continue ;; esac
  u=$(pick_kmod "$k")
  if [ -n "$u" ]; then dl "$u" && DONE="$DONE $k"; fi
done

apk update || echo 'apk update 未成功，继续本地安装'

round=1
while [ $round -le 5 ]; do
  echo "第 $round 次安装"
  if apk add --allow-untrusted $LOCAL > apk.log 2>&1; then
    echo "安装成功：$PANEL；建议 reboot，同一时间只开一个面板。"
    exit 0
  fi
  cat apk.log
  MISS=$(grep -oE '[A-Za-z0-9._+-]+ \(no such package\)' apk.log | sed 's/ (no such package)//' | sort -u)
  [ -z "$MISS" ] && break
  added=0
  for p in $MISS; do
    case $p in
      kmod-*)
        case " $DONE " in *" $p "*) continue ;; esac
        u=$(pick_kmod "$p")
        if [ -z "$u" ]; then echo "release 缺少 $p，需按此内核单独编译，把报错发回。"; continue; fi
        if dl "$u"; then DONE="$DONE $p"; added=1; fi ;;
      *) echo "缺用户态包 $p，请检查 /etc/apk/repositories 与 apk update。" ;;
    esac
  done
  [ $added -eq 0 ] && break
  round=$((round+1))
done
echo "安装未完成，日志 $WORK/apk.log"
exit 5
