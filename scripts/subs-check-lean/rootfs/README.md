# subs-check 精简版（光猫 / aarch64）

官方 beck-8/subs-check 的瘦身版：去掉内嵌的 Node.js 24 + Sub-Store（二进制从 116MB 降到约 70MB），
保留节点检测、测速、Web 控制面板、mihomo 内核，并由程序自己导出 `base64.txt` 分享链接订阅（小火箭可用）。
日志默认写 `/tmp`（内存盘），结果输出放 `/tmp`，不伤 NAND。

## 安装

在光猫 SSH（root）里执行一条命令：自动下载、解压、安装到 `/subs-check`、注册开机自启，装完删除压缩包。

arm64（光猫）：

```sh
cd /tmp && wget -q https://github.com/lzuodongtimes/Proxy/releases/download/subs-check-lean-arm64/subs-check-lean-arm64.tar.gz && tar -xzf subs-check-lean-arm64.tar.gz && sh subs-check-lean/install.sh
```

如果光猫上没有 wget 支持 https，可改用 curl：

```sh
cd /tmp && curl -fL -o subs-check-lean-arm64.tar.gz https://github.com/lzuodongtimes/Proxy/releases/download/subs-check-lean-arm64/subs-check-lean-arm64.tar.gz && tar -xzf subs-check-lean-arm64.tar.gz && sh subs-check-lean/install.sh
```

## 安装后

- 配置文件：`/subs-check/config.yaml`
  - `sub-urls`：填你的订阅链接（可多条）
  - `api-key`：Web 面板登录密钥，默认 `change-me-please`，**请改掉**
  - 改完保存自动生效（或 `/etc/init.d/subs-check restart`）
- Web 面板：`http://光猫IP:8199/admin`（输入 api-key；可网页直接改配置、手动触发检测、看日志和结果）
- 订阅地址：
  - 小火箭 / v2rayN / NekoBox 等：`http://光猫IP:8199/base64.txt`
  - Clash / mihomo / OpenClash（proxy-provider 节点表）：`http://光猫IP:8199/all.yaml`
- 日志：`/tmp/subs-check.log`；检测结果：`/tmp/subs-check-output/`
- 服务控制：`/etc/init.d/subs-check start|stop|restart`
- 卸载：`/etc/init.d/subs-check stop && /etc/init.d/subs-check disable && rm -rf /subs-check /etc/init.d/subs-check`
