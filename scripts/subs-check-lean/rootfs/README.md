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

## 小内存光猫优化（重要，默认已调好）

本精简包默认配置已针对约 432MB RAM 的光猫调优，**全新安装开箱即用**，一般不用再改。原理和手动调整方法如下。

### 1. 内存硬约束：GOMEMLIMIT（防止被 OOM 杀进程）

subs-check 是 Go 程序。Go 1.19+ 支持用 `GOMEMLIMIT` 环境变量给运行时设一个"堆内存软上限"：快到上限时 Go 会主动加速回收，而不是一路涨到被内核 OOM killer 杀掉。默认包里启动脚本已设 `GOMEMLIMIT=150MiB`。

**它是什么**：软目标，不是硬天花板。进程实际 RSS 会比它略高（还含运行时、栈、缓冲区），实测峰值约 175MB，但离 198MB 的 OOM 线有余量，正因如此才能稳定跑。

**怎么修改**（内存更大的机器可调高，例如 256MiB；更小的调低，如 120MiB）：

```sh
# 编辑启动脚本，把 GOMEMLIMIT=150MiB 改成你要的值
sed -i 's/GOMEMLIMIT=[0-9]*MiB/GOMEMLIMIT=256MiB/' /etc/init.d/subs-check
/etc/init.d/subs-check restart    # 重启后生效
grep GOMEMLIMIT /etc/init.d/subs-check   # 确认已改
```

经验值：`GOMEMLIMIT ≈ 设备可用内存 × 0.8`。改完若进程仍被 OOM 杀，调低它；若内存长期用不满、想少些 GC 开销，调高它。

### 2. 五个关键并发/检测参数（config.yaml）

这些已写进默认 `config.yaml`，改之前先理解：

| 参数 | 默认值 | 作用与取舍 |
| --- | --- | --- |
| `sub-urls-concurrent` | `2` | 订阅源同时拉取数，**OOM 头号元凶，千万别调大**。源多、每源上万节点时并发一高解析就爆内存；串行慢一点但绝不崩。 |
| `concurrent` | `12` | 节点检测并发。实测 12 最快且稳；再高不会更快（高并发下大量请求超时，更难凑够可用节点），还可能撞内存线。 |
| `speed-test-url` | `""`（关闭） | 测速开关。留空=不测速，提速省流量；要按速度排序就填回测速文件 URL，但小内存设备会明显变慢。 |
| `success-limit` | `20` | 凑够 20 个可用节点就结束本轮（0=全测）。让一轮几十秒跑完，不必等几万个节点。 |
| `download-mb` | `2` | 测速下载量，配合测速用；关测速时无影响。 |

改完保存自动生效（或 `/etc/init.d/subs-check restart`）。

### 3. 为什么这样配

小内存设备的瓶颈不在节点数，而在"订阅拉取时的内存峰值"和"测速流量"。所以策略是：订阅串行拉取（压内存峰值）+ GOMEMLIMIT 兜底（Go 主动回收）+ 关测速（提速）+ success-limit 控制每轮时长。这样 53 个订阅源全保留、一轮几十秒、不 OOM。

## 一键卸载

方式一（菜单）：运行 `sh /subs-check/subs-check.sh`，输入 `2` 回车。

方式二（一条命令）：

```sh
sh /subs-check/subs-check.sh uninstall 2>/dev/null || { /etc/init.d/subs-check stop 2>/dev/null; /etc/init.d/subs-check disable 2>/dev/null; rm -rf /subs-check /etc/init.d/subs-check /tmp/subs-check.log* /tmp/subs-check-gin.log* /tmp/subs-check-output /tmp/subs-check-lean*; }
```

效果：只停止本服务并删除本程序自己的文件（`/subs-check`、`/etc/init.d/subs-check`、`/tmp` 下的 `subs-check` 日志和检测结果），**不修改防火墙、不碰其他插件/脚本和系统文件**，不影响光猫上其他程序正常运行。
