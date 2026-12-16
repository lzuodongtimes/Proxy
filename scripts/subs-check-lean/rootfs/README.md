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
  - `api-key`：Web 面板登录密钥，默认配置为 `admin`，打开 `http://光猫IP:8199/admin` 需输入该密钥
  - 如需免登录，把 `api-key` 留空即可，改完保存自动生效（或 `/etc/init.d/subs-check restart`）
  - ⚠️ 若面板暴露到公网，务必保留 api-key，否则任何人都能改配置
  - `sub-store-port`：**务必保持留空 `""`**。精简版已移除 Sub-Store，这里若被填了值（如旧配置残留的 `8299`），程序会去连 `127.0.0.1:8299` 报 connection refused，还会导致 `base64.txt` 无法生成。从旧版升级后请特别检查此项为空。
- Web 面板：`http://光猫IP:8199/admin`（默认密钥 `admin`，可网页直接改配置、手动触发检测、看日志和结果）
- `github-token`：默认配置为占位提示文本。结果保存方式 `save-method: gist` 需要令牌，安装后在面板填入你自己的 GitHub 令牌即可启用 Gist 保存；不想用 Gist 可把 `save-method` 改为 `local`，结果存本机，无需令牌。
  - 令牌属于个人敏感凭据，请勿使用他人令牌或把真实令牌提交到公开仓库。
- 订阅地址：
  - 小火箭 / v2rayN / NekoBox 等：`http://光猫IP:8199/base64.txt`
  - Clash / mihomo / OpenClash（proxy-provider 节点表）：`http://光猫IP:8199/all.yaml`
- 日志：`/tmp/subs-check.log`；检测结果：`/tmp/subs-check-output/`
- 服务控制：`/etc/init.d/subs-check start|stop|restart`

### 获取 GitHub 令牌（Gist 保存用）

`save-method: gist` 需要一个 Personal Access Token（**经典令牌**）。注意 GitHub 的令牌**只在生成那一刻完整显示一次**，关掉页面后就再也看不到完整值了，忘了只能重新生成。

**直达链接**（登录 GitHub 后点开即可，等同于下面手动导航的 1-3 步）：

- 生成经典令牌：https://github.com/settings/tokens/new
- 令牌列表（查看 / 撤销 / 重新生成）：https://github.com/settings/tokens

手动导航路径：

1. 登录 github.com，右上角头像 → **Settings**
2. 左侧最下方 **Developer settings** → **Personal access tokens** → **Tokens (classic)**
3. 点 **Generate new token (classic)**：
   - Note：随便填，如 `subs-check`
   - Expiration：建议 90 天
   - Select scopes：**只勾选 `gist`** 一项，其它 scope 不用勾
4. 点底部 **Generate token**，立刻复制 `ghp_` 开头的字符串
5. 填进 `/subs-check/config.yaml` 的 `github-token`，或在 Web 面板里改，保存后自动生效

- ⚠️ 必须选 **Classic（经典令牌）**：Fine-grained（细粒度）令牌不支持 Gist API，用它上传会失败。
- ⚠️ 令牌等于密码：不要发给别人、不要提交到公开仓库；泄露了就去令牌列表 Revoke 掉重新生成一个。
- 不想用 Gist：把 `save-method` 改成 `local`，结果存本机，完全不需要令牌。

### 彻底停止服务（不删除）

先分清三种"停"，别搞混：

| 目的 | 操作 | 效果 |
| --- | --- | --- |
| 只停当前这一轮检测 | Web 面板点"强制停止" | 当前轮中止，但定时器还在，下一轮会继续 |
| 彻底停服务、**保留程序和配置** | `stop` + `disable`（下方命令） | 进程不再运行，重启也不会自启，文件全保留 |
| 卸载并删除 | 见文末"一键卸载" | 删除程序和文件 |

彻底停止（保留一切文件，只是不再运行）：

```sh
/etc/init.d/subs-check stop        # 停掉当前进程
/etc/init.d/subs-check disable     # 取消开机自启，防止重启后又跑起来
```

确认已停干净：

```sh
ps | grep '[s]ubs-check' || echo "已无 subs-check 进程"
ls /etc/rc.d/ | grep subs-check || echo "已无开机自启链接"
```

以后想恢复：

```sh
/etc/init.d/subs-check enable
/etc/init.d/subs-check start
```

说明：启动脚本配了 `respawn`（进程意外退出会被自动拉起），但执行 `stop` 属于正常停止、不会触发 respawn；再 `disable` 删掉 `/etc/rc.d/` 里的自启软链，设备重启后也不会再启动。程序文件、配置、Gist 订阅原样保留。

## 小内存光猫优化（重要，默认已调好）

本精简包默认配置已针对约 432MB RAM 的光猫调优，**全新安装开箱即用**，一般不用再改。原理和手动调整方法如下。

### 1. 内存硬约束：GOMEMLIMIT（防止被 OOM 杀进程）

subs-check 是 Go 程序。Go 1.19+ 支持用 `GOMEMLIMIT` 环境变量给运行时设一个"堆内存软上限"：快到上限时 Go 会主动加速回收，而不是一路涨到被内核 OOM killer 杀掉。默认包里启动脚本已设 `GOMEMLIMIT=200MiB`。

**它是什么**：软目标，不是硬天花板。进程实际 RSS 会比它略高，还含运行时、栈和缓冲区。200MiB 为 1.1 光猫实测稳定值，内存更小的设备可按需调低。

**怎么修改**（内存更大的机器可调高，例如 256MiB；更小的调低，如 150MiB）：

```sh
# 编辑启动脚本，把 GOMEMLIMIT=200MiB 改成你要的值
sed -i 's/GOMEMLIMIT=[0-9]*MiB/GOMEMLIMIT=256MiB/' /etc/init.d/subs-check
/etc/init.d/subs-check restart    # 重启后生效
grep GOMEMLIMIT /etc/init.d/subs-check   # 确认已改
```

经验值：`GOMEMLIMIT ≈ 设备可用内存 × 0.8`。改完若进程仍被 OOM 杀，调低它；若内存长期用不满、想少些 GC 开销，调高它。

### 2. 五个关键并发/检测参数（config.yaml）

这些已写进默认 `config.yaml`，改之前先理解：

| 参数 | 默认值 | 作用与取舍 |
| --- | --- | --- |
| `concurrent` | `24` | 节点测活并发数，1.1 光猫实测值。 |
| `media-concurrent` | `8` | 媒体检测并发数。 |
| `speed-concurrent` | `8` | 测速并发数，降低以减少带宽争抢。 |
| `sub-urls-concurrent` | `4` | 订阅源同时拉取数，加快每轮检测。内存紧张的设备可调低到 2 或 1。 |
| `check-interval` | `60` | 检测间隔，单位分钟。 |
| `timeout` | `3000` | 节点测活超时，单位毫秒。 |
| `min-speed` | `256` | 测速达标下限，配置值按 KB/s 填写，256 即 250 KB/s。 |
| `download-timeout` | `10` | 测速下载超时，单位秒。 |
| `download-mb` | `2` | 单节点测速下载量，单位 MB。 |
| `speed-test-url` | Apple 官方 CDN | 测速文件地址，留空表示关闭测速。 |
| `success-limit` | `0` | 可用节点数量上限，0 表示不限制，本轮测完全部节点。 |
| `rename-node` | `true` | 节点名附加地区与测速标签。 |
| `media-check` | `true` | 流媒体解锁检测开关，关闭后 `platforms` 不生效。 |
| `platforms` | 9 个平台 | 解锁检测列表：iprisk / tiktok / youtube / netflix / disney / openai / gemini / claude / spotify；顺序即节点名里的标签顺序。 |
| `github-proxy` | `https://ghproxy.net/` | GitHub 下载代理，用于拉取订阅，仅支持单个地址。 |
| `max-nodes` | 未设置 | 精简版补丁参数：开启测速后按速度降序保留最快的前 N 个节点写入 all.yaml / base64.txt，0 或不设置表示不限制。需要时自行添加。 |

改完保存自动生效（或 `/etc/init.d/subs-check restart`）。

### 3. 为什么这样配

默认配置开启测速，对全部节点测活后按速度排序。内存由启动脚本 GOMEMLIMIT=200MiB 兜底，Go 运行时接近上限时主动回收，避免 OOM。订阅源按四通道加速拉取，53 个源全部保留。如设备内存更小，可调低 GOMEMLIMIT 与并发数，或关闭测速。

## 一键卸载

方式一（菜单）：运行 `sh /subs-check/subs-check.sh`，输入 `2` 回车。

方式二（一条命令）：

```sh
sh /subs-check/subs-check.sh uninstall 2>/dev/null || { /etc/init.d/subs-check stop 2>/dev/null; /etc/init.d/subs-check disable 2>/dev/null; rm -rf /subs-check /etc/init.d/subs-check /tmp/subs-check.log* /tmp/subs-check-gin.log* /tmp/subs-check-output /tmp/subs-check-lean*; }
```

效果：只停止本服务并删除本程序自己的文件（`/subs-check`、`/etc/init.d/subs-check`、`/tmp` 下的 `subs-check` 日志和检测结果），**不修改防火墙、不碰其他插件/脚本和系统文件**，不影响光猫上其他程序正常运行。
