#!/usr/bin/env python3
"""给上游 beck-8/subs-check 打上「精简版（无 Node.js / Sub-Store）」补丁。

改动共四处，且都做了锚点断言，上游变动导致锚点对不上时会明确报错：
1. app/app.go          —— 未内嵌 Node/Sub-Store 时强制关闭 sub-store-port
2. assets/sub_run.go   —— RunSubStoreService 在无内嵌 Node 时直接返回，避免空资源循环报错
3. save/save.go        —— 没有 Sub-Store 时由本程序生成 base64.txt（BuildBase64Subscription）
4. app/server.go       —— 鉴权中间件改为动态读取全局 api-key：改配置文件后热重载立即生效，无需重启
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

    # 4. 修复「改了 api-key 不生效」：上游 authMiddleware(key) 在启动时按值捕获 key，
    #    配置文件热重载只更新 config.GlobalConfig.APIKey，中间件里的旧 key 不变。
    #    改为中间件内动态取全局值，改完配置即刻生效，无需重启服务。
    patch_once(
        src / "app/server.go",
        """func (app *App) authMiddleware(key string) gin.HandlerFunc {
	return func(c *gin.Context) {
		apiKey := c.GetHeader("X-API-Key")
		if subtle.ConstantTimeCompare([]byte(apiKey), []byte(key)) != 1 {""",
        """func (app *App) authMiddleware(_ string) gin.HandlerFunc {
	return func(c *gin.Context) {
		apiKey := c.GetHeader("X-API-Key")
		// 精简版补丁：动态读取全局 api-key，配置文件热重载后新密码立即生效，无需重启
		key := config.GlobalConfig.APIKey
		if subtle.ConstantTimeCompare([]byte(apiKey), []byte(key)) != 1 {""",
        "动态读取全局 api-key",
    )

    print("all patches applied")


if __name__ == "__main__":
    main()
