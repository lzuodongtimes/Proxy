# Proxy

把 ponwrt（airoha / an7581、apk 体系、内核 6.18）上常用的九个代理面板编成一包 apk，全部带中文语言包，装到现有固件上即可，不用重刷。

## 内容

- PassWall、PassWall2、OpenClash、Nikki、SSR Plus+、HomeProxy、luci-app-sing-box、大鹅 dae（luci-app-daeuniverse）、honk
- 每个面板的 `luci-i18n-*-zh-cn` 中文包，以及它们跑起来要用的核心（xray-core、sing-box、mihomo、hysteria、dae、honk 等）

## 怎么跑

Actions → `Build proxy LuCI packages (apk / airoha)` → Run workflow。

| 输入 | 说明 |
| --- | --- |
| `ponwrt_ref` | 默认 `master`；**内核版本必须和固件一致**（kmod 依赖 `kernel (= 6.18.60~vermagic)`），不同就用固件那次的提交 |
| `target` | `an7581` / `an7583` |
| `skip_kernel` | 只编用户态包、跳过内核（kmod 会缺，仅调试用） |

产物：`proxy-apks-<target>-<内核版本>.zip` / `.tar.gz`，内含 `apk/`、`install.sh`、`README.md`、`failed.txt`（这轮没编过的包）和每个包的编译日志。

## 和硬件卸载固件的关系

- kmod 的依赖是 `kernel (= 6.18.60~<vermagic>)`，vermagic 只看内核配置里的 SMP / PREEMPT / MODULE_UNLOAD 这几位，不随 airoha 补丁变。所以只要 `ponwrt_ref` 与固件同一版本内核、配置同样用 `configs/an7581.config`，这里编出来的 kmod 能装进去。
- **功能上会打架**：模式 B 的桥接硬件卸载（`nft_bridge_offload=1`）把已建立的 L2 流转交给 PPE，绕过 netfilter；而 PassWall / OpenClash / HomeProxy 都靠 nftables 的 TPROXY 劫持。两者同时开，代理可能一句话都看不到。真要用代理，先把 `nft_bridge_offload` 写 0 再 `firewall restart`，或者只在非桥接的三层路由路径上跑代理。

## 约定

- 源码不进来，构建时现场拉：ponwrt 本体 + kenzok8/small（passwall 系 / openclash / ssr-plus / nikki 与核心）+ QiuSimons/luci-app-daeuniverse（dae、honk）+ lauyv/luci-app-sing-box。
- 编译是「一个包失败不影响别的」，最后把失败的列在 `failed.txt`，所以一轮就能看出到底哪些不兼容。
- 这些面板实际只能同时开一个，都会抢 nftables 规则和 53 端口。

## subs-check 精简版（光猫 / aarch64）

[beck-8/subs-check](https://github.com/beck-8/subs-check) 的精简版：去掉内嵌的 Node.js 24 + Sub-Store（二进制从 116MB 降到约 70MB），保留节点检测、测速、Web 控制面板和 mihomo 内核；程序自带把节点转成分享链接并生成 `base64.txt` 的能力（小火箭可用）。日志和检测结果都写 `/tmp` 内存盘，不写 NAND。

- 构建：Actions → `Build lean subs-check for optical modem` → Run workflow（可选 `subs_check_ref`、`arch=arm64/amd64`；每次现场下载最新上游源码并打精简补丁）。
- 产物：Release `subs-check-lean-<arch>` 下的 `subs-check-lean-<arch>.tar.gz`，内含 `subs-check`、`subs-check.sh`、`config.yaml`、`subs-check.init`（procd 启动脚本）、`README.md`。

### 安装方法

SSH 登录光猫（root）执行这一条：自动下载 → 解压 → **进入脚本菜单**，是否安装由你自己选。

命令只负责下载解压并打开菜单，**不会直接安装**。菜单会显示 **1) 安装 2) 卸载 0) 退出**：输入 `1` 回车才会安装（装到 `/subs-check`、设为开机自启，装完自动删除压缩包）；不想装就输 `0` 退出。
安装后脚本会保存为 `/subs-check/subs-check.sh`（同名），以后运行 `sh /subs-check/subs-check.sh` 选 2 即可卸载。

```sh
cd /tmp && wget -q https://github.com/lzuodongtimes/Proxy/releases/download/subs-check-lean-arm64/subs-check-lean-arm64.tar.gz -O subs-check-lean-arm64.tar.gz && tar -xzf subs-check-lean-arm64.tar.gz && sh subs-check-lean/subs-check.sh
```

若 wget 不支持 https，可用 curl：

```sh
cd /tmp && curl -fL -o subs-check-lean-arm64.tar.gz https://github.com/lzuodongtimes/Proxy/releases/download/subs-check-lean-arm64/subs-check-lean-arm64.tar.gz && tar -xzf subs-check-lean-arm64.tar.gz && sh subs-check-lean/subs-check.sh
```

### 手动上传安装（先把压缩包装到光猫再装）

如果光猫不方便直接联网下载 GitHub，先把 `subs-check-lean-arm64.tar.gz` 传到光猫 `/tmp`：

```sh
# 在电脑上执行（把 光猫IP 换成实际地址）
scp subs-check-lean-arm64.tar.gz root@光猫IP:/tmp/
```

（也可以用 WinSCP、FinalShell、光猫网页终端等方式上传到 `/tmp`。）然后 SSH 登录光猫（root）执行：

```sh
cd /tmp && tar -xzf subs-check-lean-arm64.tar.gz && sh subs-check-lean/subs-check.sh
```

同样只进菜单、不直接安装：输入 `1` 回车才安装；装完自动删除 `/tmp/subs-check-lean` 解压目录和压缩包；压缩包传在别的目录（比如 U 盘）时，`cd` 过去解压并执行 `sh subs-check-lean/subs-check.sh` 即可。

### 安装后的配置与订阅地址

- 配置文件：`/subs-check/config.yaml`
  - `sub-urls`：填你的订阅链接（可多条）
  - `api-key`：Web 面板登录密钥，默认配置为 `admin`，打开面板需输入该密钥；如需免登录，把 `api-key` 留空即可，改完保存自动生效
  - `sub-store-port`：**务必保持留空 `""`**。精简版已移除 Sub-Store，这里若被填了值（如旧配置残留的 `8299`），程序会去连 `127.0.0.1:8299` 报 connection refused，还会导致 `base64.txt` 无法生成。从旧版升级后请特别检查此项为空。
  - `github-token`：默认配置为占位提示文本。`save-method: gist` 需要令牌，安装后在面板填入你自己的 GitHub 令牌即可启用 Gist 保存；不想用 Gist 可把 `save-method` 改为 `local`，结果存本机，无需令牌。令牌属于个人敏感凭据，请勿提交到公开仓库。
  - ⚠️ 若面板暴露到公网，务必保留 api-key，否则任何人都能改配置
  - 改完保存自动生效，或执行 `/etc/init.d/subs-check restart`
- Web 控制面板：`http://光猫IP:8199/admin`（默认密钥 `admin`，可网页改配置、手动触发检测、看日志和结果）
- 订阅地址：
  - 小火箭 / v2rayN / NekoBox 等通用：`http://光猫IP:8199/base64.txt`
  - Clash / mihomo / OpenClash（proxy-provider 节点表）：`http://光猫IP:8199/all.yaml`
- 日志：`/tmp/subs-check.log`；检测结果：`/tmp/subs-check-output/`
- 服务控制：`/etc/init.d/subs-check start|stop|restart`

### 获取 GitHub 令牌（Gist 保存用）

`save-method: gist` 需要 Personal Access Token（**经典令牌**）。GitHub 令牌**只在生成那一刻完整显示一次**，关掉页面后无法再查看，忘了只能重新生成。

**直达链接**（登录 GitHub 后点开即可，等同于下面手动导航）：

- 生成经典令牌：https://github.com/settings/tokens/new
- 令牌列表（查看 / 撤销 / 重新生成）：https://github.com/settings/tokens

手动导航路径：

1. 右上角头像 → **Settings** → 左侧最下方 **Developer settings** → **Personal access tokens** → **Tokens (classic)**
2. **Generate new token (classic)**：Note 随便填，Expiration 建议 90 天，Select scopes **只勾 `gist`**
3. 点 **Generate token**，立刻复制 `ghp_` 开头的字符串，填到配置 `github-token` 或 Web 面板里

- ⚠️ 必须选 **Classic**：Fine-grained 令牌不支持 Gist API，上传会失败。
- ⚠️ 令牌等于密码，不要提交到公开仓库；泄露后去列表 Revoke 并重新生成。
- 不用 Gist 就把 `save-method` 改成 `local`，结果存本机，无需令牌。

### 彻底停止服务（不删除）

| 目的 | 操作 | 效果 |
| --- | --- | --- |
| 只停当前这轮检测 | Web 面板"强制停止" | 当前轮中止，下一轮还会继续 |
| 彻底停服务、**保留程序和配置** | `stop` + `disable` | 不再运行、重启不自启，文件全保留 |
| 卸载删除 | 见文末"一键卸载" | 删除程序和文件 |

```sh
/etc/init.d/subs-check stop        # 停掉当前进程
/etc/init.d/subs-check disable     # 取消开机自启
# 验证
ps | grep '[s]ubs-check' || echo "已无 subs-check 进程"
ls /etc/rc.d/ | grep subs-check || echo "已无开机自启链接"
# 恢复
/etc/init.d/subs-check enable && /etc/init.d/subs-check start
```

启动脚本虽配了 `respawn`，但 `stop` 是正常停止、不会触发自动拉起；`disable` 删掉自启软链，重启后也不会再启动。程序、配置、订阅都原样保留。

### 小内存光猫优化（重要，默认已调好）

默认配置采用 1.1 光猫实测参数，全新安装开箱即用。原理与手动调整方法：

**内存硬约束 GOMEMLIMIT**：subs-check 是 Go 程序，启动脚本已设 `GOMEMLIMIT=200MiB`，让 Go 运行时主动把堆压在软上限内，避免被内核 OOM 杀掉。这是"软目标"非硬天花板，实际 RSS 略高，200MiB 为 1.1 光猫实测稳定值。修改方法：

```sh
sed -i 's/GOMEMLIMIT=[0-9]*MiB/GOMEMLIMIT=256MiB/' /etc/init.d/subs-check
/etc/init.d/subs-check restart
grep GOMEMLIMIT /etc/init.d/subs-check
```

经验值 `GOMEMLIMIT ≈ 可用内存 × 0.8`。

**config.yaml 关键参数（默认已优化）**：

| 参数 | 默认值 | 说明 |
| --- | --- | --- |
| `concurrent` | `24` | 节点测活并发数，1.1 光猫实测值 |
| `media-concurrent` | `8` | 媒体检测并发数 |
| `speed-concurrent` | `8` | 测速并发数，降低以减少带宽争抢 |
| `sub-urls-concurrent` | `4` | 订阅同时拉取数，加快每轮检测；内存紧张可调低到 2 或 1 |
| `check-interval` | `60` | 检测间隔，单位分钟 |
| `timeout` | `3000` | 节点测活超时，单位毫秒 |
| `min-speed` | `256` | 测速达标下限，配置值按 KB/s 填写，256 即 250 KB/s |
| `download-timeout` | `10` | 测速下载超时，单位秒 |
| `download-mb` | `2` | 单节点测速下载量，单位 MB |
| `speed-test-url` | Apple 官方 CDN | 测速文件地址，留空表示关闭测速 |
| `success-limit` | `0` | 可用节点数量上限，0 表示不限制，本轮测完全部节点 |
| `rename-node` | `true` | 节点名附加地区与测速标签 |
| `github-proxy` | `https://ghproxy.net/` | GitHub 下载代理，用于拉取订阅，仅支持单个地址 |
| `max-nodes` | 未设置 | 精简版补丁参数：开启测速后按速度取最快前 N 个写入订阅，0 或不设置表示不限制，需要时自行添加 |

策略：默认开启测速，对全部节点测活后按速度排序；内存由 GOMEMLIMIT=200MiB 兜底，Go 运行时接近上限时主动回收，避免 OOM；订阅源按四通道加速拉取，全部保留。内存更小的设备可调低 GOMEMLIMIT 与并发数，或关闭测速。改完保存自动生效或 `/etc/init.d/subs-check restart`。

### 一键卸载

方式一（菜单）：运行 `sh /subs-check/subs-check.sh`，输入 `2` 回车。

方式二（一条命令）：

```sh
sh /subs-check/subs-check.sh uninstall 2>/dev/null || { /etc/init.d/subs-check stop 2>/dev/null; /etc/init.d/subs-check disable 2>/dev/null; rm -rf /subs-check /etc/init.d/subs-check /tmp/subs-check.log* /tmp/subs-check-gin.log* /tmp/subs-check-output /tmp/subs-check-lean*; }
```

效果：只停止本服务并删除本程序自己的文件（`/subs-check`、`/etc/init.d/subs-check`、`/tmp` 下的 `subs-check` 日志和检测结果），**不修改防火墙、不碰其他插件/脚本和系统文件**，不影响光猫上其他程序正常运行。
