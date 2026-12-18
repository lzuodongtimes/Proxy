#!/usr/bin/env python3
"""给上游 beck-8/subs-check 打上「精简版（无 Node.js / Sub-Store）」补丁。

改动共八处，且都做了锚点断言，上游变动导致锚点对不上时会明确报错：
1. app/app.go          —— 未内嵌 Node/Sub-Store 时强制关闭 sub-store-port
2. assets/sub_run.go   —— RunSubStoreService 在无内嵌 Node 时直接返回，避免空资源循环报错
3. save/save.go        —— 没有 Sub-Store 时由本程序生成 base64.txt（BuildBase64Subscription）
4. app/server.go       —— 鉴权中间件动态读取全局 api-key（改配置即时生效）；api-key 留空时免登录直接放行
5. app/server.go       —— api-key 留空时不再生成随机密码，保持为空以实现免登录
6. config/config.go    —— 新增 max-nodes 参数（测速后按速度取前 N 个节点）
7. save/save.go        —— save.go 引入 sort 包
8. save/save.go        —— 保存前按 Speed 降序排序并截断到 max-nodes
9. init.go             —— 把 time.Local 固定为东八区，确保日志时间恒为北京时间（不依赖 TZ 环境变量 / 系统时区库）
"""
import sys
from pathlib import Path


def patch_once(path: Path, old: str, new: str, marker: str) -> None:
    s = path.read_text(encoding="utf-8")
    if marker in s:
        print(f"[skip] {path.name} 已打过补丁")
        return
    if old not in s:
        raise SystemExit(f"[error] {path} 锚点未找到，上游源码可能已变动，请更新 patcher.py:\n{old[:200]}")
    s = s.replace(old, new, 1)
    path.write_text(s, encoding="utf-8")
    print(f"[ok] patched {path}")


def main() -> None:
    if len(sys.argv) < 2:
        raise SystemExit("usage: patcher.py <subs-check-source-dir>")
    src = Path(sys.argv[1])

    patch_once(
        src / "app/app.go",
        """	// 初始化 DNS resolver（必须在任何 proxy 连接之前，影响 mihomo 全局 resolver）
	if err := initResolver(); err != nil {""",
        """	// 精简版（未内嵌 Node.js / Sub-Store）：强制关闭内置 sub-store，避免空资源解压循环报错
	if len(assets.EmbeddedNode) == 0 || len(assets.EmbeddedSubStore) == 0 {
		if config.GlobalConfig.SubStorePort != "" {
			slog.Warn("本二进制为精简版（未内嵌 Node.js/Sub-Store），已忽略配置中的 sub-store-port")
		}
		config.GlobalConfig.SubStorePort = ""
	}

	// 初始化 DNS resolver（必须在任何 proxy 连接之前，影响 mihomo 全局 resolver）
	if err := initResolver(); err != nil {""",
        "本二进制为精简版（未内嵌 Node.js/Sub-Store）",
    )

    patch_once(
        src / "assets/sub_run.go",
        """func RunSubStoreService() {
	for {""",
        """func RunSubStoreService() {
	if len(EmbeddedNode) == 0 {
		slog.Warn("lean build: 未内置 Node.js / Sub-Store，sub-store 功能不可用，请保持 sub-store-port 为空")
		return
	}
	for {""",
        "lean build: 未内置 Node.js / Sub-Store",
    )

    patch_once(
        src / "save/save.go",
        """			fmt.Sprintf("%s/download/%s?target=V2Ray", utils.BaseURL, utils.SubName),
			"base64.txt",
		)
	}
""",
        """			fmt.Sprintf("%s/download/%s?target=V2Ray", utils.BaseURL, utils.SubName),
			"base64.txt",
		)
	} else {
		// 精简版（未内嵌 Node.js/Sub-Store）：程序自己把节点转成分享链接并 base64 编码，
		// 生成给小火箭 / v2rayN 等客户端用的 base64.txt，不依赖 Sub-Store。
		base64Data = BuildBase64Subscription(results)
	}
""",
        "base64Data = BuildBase64Subscription(results)",
    )

    # 4. 鉴权：改了 api-key 要即时生效（热重载），且 api-key 留空 = 面板免登录。
    #    上游 authMiddleware(key) 启动时按值捕获 key，热重载只更新 config.GlobalConfig.APIKey；
    #    改为中间件内动态取全局值，并在值为空时跳过鉴权直接放行。
    patch_once(
        src / "app/server.go",
        """func (app *App) authMiddleware(key string) gin.HandlerFunc {
	return func(c *gin.Context) {
		apiKey := c.GetHeader("X-API-Key")
		if subtle.ConstantTimeCompare([]byte(apiKey), []byte(key)) != 1 {""",
        """func (app *App) authMiddleware(_ string) gin.HandlerFunc {
	return func(c *gin.Context) {
		// 精简版补丁：动态读取全局 api-key（改配置即时生效）；api-key 为空 => 面板免登录，直接放行
		key := config.GlobalConfig.APIKey
		if key == "" {
			c.Next()
			return
		}
		apiKey := c.GetHeader("X-API-Key")
		if subtle.ConstantTimeCompare([]byte(apiKey), []byte(key)) != 1 {""",
        "api-key 为空 => 面板免登录，直接放行",
    )

    # 5. 阻止上游在 api-key 留空时生成随机 6 位密码（否则永远无法免登录）。
    #    保留 API_KEY 环境变量覆盖能力，只去掉随机密码生成。
    patch_once(
        src / "app/server.go",
        """	if config.GlobalConfig.EnableWebUI {
		if config.GlobalConfig.APIKey == "" {
			if apiKey := os.Getenv("API_KEY"); apiKey != "" {
				config.GlobalConfig.APIKey = apiKey
			} else {
				config.GlobalConfig.APIKey = GenerateSimpleKey()
				slog.Warn("未设置api-key，已生成一个随机api-key", "api-key", config.GlobalConfig.APIKey)
			}
		}
""",
        """	if config.GlobalConfig.EnableWebUI {
		// 精简版补丁：api-key 留空时不再生成随机密码，保持为空 => 面板免登录；仍支持 API_KEY 环境变量
		if config.GlobalConfig.APIKey == "" {
			if apiKey := os.Getenv("API_KEY"); apiKey != "" {
				config.GlobalConfig.APIKey = apiKey
			} else {
				slog.Info("api-key 为空，Web 面板为免登录模式（如需密码请在 config.yaml 填写 api-key）")
			}
		}
""",
        "Web 面板为免登录模式",
    )

    # 6. 新增 max-nodes 配置字段：测速后按速度取前 N 个节点（0=不限制，保持原序）
    patch_once(
        src / "config/config.go",
        '''	MinSpeed             int       `yaml:"min-speed"`
	Timeout              int       `yaml:"timeout"`''',
        '''	MinSpeed             int       `yaml:"min-speed"`
	Timeout              int       `yaml:"timeout"`
	MaxNodes             int       `yaml:"max-nodes"` // 精简版补丁：测速后按速度降序取前 N 个节点，0=不限制''',
        'yaml:"max-nodes"',
    )

    # 7. save.go 需要 sort 包
    patch_once(
        src / "save/save.go",
        '''	"net/http"

	"github.com/beck-8/subs-check/check"''',
        '''	"net/http"
	"sort"

	"github.com/beck-8/subs-check/check"''',
        '\t"sort"',
    )

    # 8. 保存前按速度降序排序并截断到 max-nodes。
    #    放在 ① history 写入之后、② 展示名渲染之前：history 保留全部通过节点，
    #    all.yaml / base64 / 结果页 / gist 都只包含前 N 个。无测速时 Speed 全 0，排序不改变结果。
    patch_once(
        src / "save/save.go",
        '''	// ② 原地 mutate:把每个 proxy 的 name 改成最终展示名''',
        '''	// 精简版补丁：测速后按速度降序取前 max-nodes 个节点（0=不限制）。
	// 放在 history 之后、展示名渲染之前，保证 all.yaml / base64 / 结果页一致。
	if n := config.GlobalConfig.MaxNodes; n > 0 && len(results) > n {
		sort.SliceStable(results, func(i, j int) bool {
			return results[i].Speed > results[j].Speed
		})
		slog.Info("精简版补丁: 按速度取前 N 个节点", "max-nodes", n, "before", len(results), "after", n)
		results = results[:n]
	}

	// ② 原地 mutate:把每个 proxy 的 name 改成最终展示名''',
        "精简版补丁: 按速度取前 N 个节点",
    )

    # 9. 时区：光猫没有 /usr/share/zoneinfo，Go 读不到时区；tint 直接用 time.Now()
    #    的 Location 打印时间，TZ 环境变量在部分 procd 环境不生效。直接把 time.Local
    #    固定为 +8，确保日志时间恒为北京时间。所有时间格式化都走 time.Local。
    patch_once(
        src / "init.go",
        '''import (
	"context"
	"fmt"
	"log/slog"
	"os"
	"strings"
''',
        '''import (
	"context"
	"fmt"
	"log/slog"
	"os"
	"strings"
	"time"
''',
        '\t"time"\n\n\t"github.com/beck-8/subs-check/app"',
    )
    patch_once(
        src / "init.go",
        '''func init() {
	// 设置依赖库日志级别''',
        '''func init() {
	// 精简版补丁：光猫通常没有 /usr/share/zoneinfo，Go 的 TZ 环境变量在 procd 下也未必生效；
	// 直接把本地时区固定为东八区，tint 日志与所有 time.Local 格式化均输出北京时间。
	time.Local = time.FixedZone("CST", 8*3600)

	// 设置依赖库日志级别''',
        'time.Local = time.FixedZone',
    )

    # 10. 保存前清洗 hysteria 带宽单位："11 Mbps" -> "11"。
    #     NormalizeBandwidth 定义在精简版自带的 bandwidth.go（随 v2ray.go 一起拷进 save 包）。
    #     放在 SaveConfig 入口（history 序列化之前），使 all.yaml / base64.txt / history /
    #     gist 四处出口在源头就是纯数字；不依赖目标设备上的 awk/base64 等外部命令。
    patch_once(
        src / "save/save.go",
        '''func SaveConfig(results []check.Result) {
	// 0 节点是常见的合理结果(如全部超时或全部被 filter 过滤),''',
        '''func SaveConfig(results []check.Result) {
	// 精简版补丁：保存前统一规范化 hysteria/hysteria2 带宽单位（"11 Mbps" -> "11"）。
	// 让 all.yaml / base64.txt / history / gist 四个出口在源头就是纯数字，
	// 避免 PassWall 等下游把带单位的值写进 sing-box 的 up_mbps 导致校验失败。
	NormalizeBandwidth(results)

	// 0 节点是常见的合理结果(如全部超时或全部被 filter 过滤),''',
        'NormalizeBandwidth(results)',
    )

    print("all patches applied")


if __name__ == "__main__":
    main()
