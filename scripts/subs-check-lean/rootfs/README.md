# subs-check 精简版（光猫 / aarch64）

官方 beck-8/subs-check 的瘦身版：去掉内嵌的 Node.js 24 + Sub-Store（二进制从 116MB 降到约 70MB），
保留节点检测、测速、Web 控制面板、mihomo 内核，并由程序自己导出 `base64.txt` 分享链接订阅（小火箭可用）。
日志默认写 `/tmp`（内存盘），结果输出放 `/tmp`，不伤 NAND。

## 安装

在光猫 SSH（root）里执行一条命令：自动下载、解压、**进入脚本菜单**，是否安装由你自己选。

命令只负责下载解压并打开菜单，**不会直接安装**。菜单会显示 **1) 安装 2) 卸载 0) 退出**：输入 `1` 回车才会安装（装到 `/subs-check`、注册开机自启，装完删除压缩包）；不想装就输 `0` 退出。
安装后脚本会保存为 `/subs-check/subs-check.sh`（同名），以后运行 `sh /subs-check/subs-check.sh` 选 2 即可卸载。

arm64（光猫）：

```sh
cd /tmp && wget -q https://github.com/lzuodongtimes/Proxy/releases/download/subs-check-lean-arm64/subs-check-lean-arm64.tar.gz && tar -xzf subs-check-lean-arm64.tar.gz && sh subs-check-lean/subs-check.sh
```

如果光猫上没有 wget 支持 https，可改用 curl：

```sh
cd /tmp && curl -fL -o subs-check-lean-arm64.tar.gz https://github.com/lzuodongtimes/Proxy/releases/download/subs-check-lean-arm64/subs-check-lean-arm64.tar.gz && tar -xzf subs-check-lean-arm64.tar.gz && sh subs-check-lean/subs-check.sh
```

## 手动上传安装（先把压缩包装到光猫再装）

如果光猫不方便直接联网下载 GitHub，可以在电脑上把 `subs-check-lean-<arch>.tar.gz` 先传到光猫的 `/tmp`：

```sh
# 在电脑上执行（把 光猫IP 换成实际地址）
scp subs-check-lean-arm64.tar.gz root@光猫IP:/tmp/
```

（也可以用 WinSCP、FinalShell、光猫网页终端等方式把压缩包传到 `/tmp`。）

然后 SSH 登录光猫（root）执行：

```sh
cd /tmp && tar -xzf subs-check-lean-arm64.tar.gz && sh subs-check-lean/subs-check.sh
```

同样只进菜单、不直接安装：输入 `1` 回车才安装；安装脚本会装到 `/subs-check`、设为开机自启，并在装完后删除 `/tmp/subs-check-lean` 解压目录和压缩包。
如果压缩包传在别的目录（比如 U 盘挂载点），`cd` 到那个目录解压后执行 `sh subs-check-lean/subs-check.sh` 即可，压缩包同样会被删除。

## 安装后

- 配置文件：`/subs-check/config.yaml`
  - `sub-urls`：填你的订阅链接（可多条）
  - `api-key`：Web 面板登录密钥，**默认留空 = 面板免登录**，打开 `http://光猫IP:8199/admin` 无需密码（适合纯内网/本地使用）
  - 需要密码时在 `api-key` 后填任意字符串即可，改完保存自动生效（或 `/etc/init.d/subs-check restart`）
  - ⚠️ 若面板暴露到公网，务必设置 api-key，否则任何人都能改配置
  - `sub-store-port`：**务必保持留空 `""`**。精简版已移除 Sub-Store，这里若被填了值（如旧配置残留的 `8299`），程序会去连 `127.0.0.1:8299` 报 connection refused，还会导致 `base64.txt` 无法生成。从旧版升级后请特别检查此项为空。
- Web 面板：`http://光猫IP:8199/admin`（默认免登录直接打开；若设了 api-key 才需输入。可网页直接改配置、手动触发检测、看日志和结果）
- 订阅地址：
  - 小火箭 / v2rayN / NekoBox 等：`http://光猫IP:8199/base64.txt`
  - Clash / mihomo / OpenClash（proxy-provider 节点表）：`http://光猫IP:8199/all.yaml`
- 日志：`/tmp/subs-check.log`；检测结果：`/tmp/subs-check-output/`
- 服务控制：`/etc/init.d/subs-check start|stop|restart`

## 一键卸载

方式一（菜单）：运行 `sh /subs-check/subs-check.sh`，输入 `2` 回车。

方式二（一条命令）：

```sh
sh /subs-check/subs-check.sh uninstall 2>/dev/null || { /etc/init.d/subs-check stop 2>/dev/null; /etc/init.d/subs-check disable 2>/dev/null; rm -rf /subs-check /etc/init.d/subs-check /tmp/subs-check.log* /tmp/subs-check-gin.log* /tmp/subs-check-output /tmp/subs-check-lean*; }
```

效果：只停止本服务并删除本程序自己的文件（`/subs-check`、`/etc/init.d/subs-check`、`/tmp` 下的 `subs-check` 日志和检测结果），**不修改防火墙、不碰其他插件/脚本和系统文件**，不影响光猫上其他程序正常运行。
