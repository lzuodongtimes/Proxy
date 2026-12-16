#!/usr/bin/env python3
"""给上游 beck-8/subs-check 打上「精简版（无 Node.js / Sub-Store）」补丁。

改动共五处，且都做了锚点断言，上游变动导致锚点对不上时会明确报错：
1. app/app.go          —— 未内嵌 Node/Sub-Store 时强制关闭 sub-store-port
2. assets/sub_run.go   —— RunSubStoreService 在无内嵌 Node 时直接返回，避免空资源循环报错
3. save/save.go        —— 没有 Sub-Store 时由本程序生成 base64.txt（BuildBase64Subscription）
4. app/server.go       —— 鉴权中间件动态读取全局 api-key（改配置即时生效）；api-key 留空时免登录直接放行
5. app/server.go       —— api-key 留空时不再生成随机密码，保持为空以实现免登录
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

    print("all patches applied")


if __name__ == "__main__":
    main()
