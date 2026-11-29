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
