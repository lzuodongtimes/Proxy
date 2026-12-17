package save

import (
	"log/slog"
	"strings"

	"github.com/beck-8/subs-check/check"
)

// normalizeBandwidthVal 把 "11 Mbps" / "20Mb/s" / "1Gbps" / "50 M" 这类
// "数字+单位" 的带宽值规整成纯数字字符串（"11" / "20" / "1" / "50"）。
// 规则：从头扫描数字（允许一个小数点），后面若紧跟空白或字母则判定为带单位，
// 截断只取数字部分；本身是纯数字则原样返回；非数字开头一律不动。
func normalizeBandwidthVal(s string) string {
	t := strings.TrimSpace(s)
	if t == "" {
		return s
	}
	i := 0
	dot := false
	for i < len(t) {
		c := t[i]
		if c >= '0' && c <= '9' {
			i++
			continue
		}
		if c == '.' && !dot && i > 0 && i+1 < len(t) && t[i+1] >= '0' && t[i+1] <= '9' {
			dot = true
			i++
			continue
		}
		break
	}
	if i == 0 {
		return s // 非数字开头，不动（避免误伤范围值/表达式）
	}
	rest := t[i:]
	if rest == "" {
		return s // 纯数字，原样保留（含 "11"）
	}
	rc := rest[0]
	// 数字后紧跟空白或字母 => 视为带单位，返回纯数字部分
	if rc == ' ' || rc == '\t' || (rc >= 'A' && rc <= 'Z') || (rc >= 'a' && rc <= 'z') {
		return t[:i]
	}
	return s
}

// NormalizeBandwidth 精简版补丁：在序列化前把所有 hysteria / hysteria2 节点的
// 带宽字段（up / down 及常见 *_mbps 变体）里"数字+单位"的脏值规整成纯数字。
//
// 背景：PassWall 等下游把 up/down 原样当 Mbps 数字写进 sing-box 的
// up_mbps / down_mbps，带单位（如 "11 Mbps"）会导致配置校验失败、节点不可用。
// 在 SaveConfig 入口调用，保证 all.yaml / base64.txt / history / gist 四处出口
// 全部输出干净值，且不依赖目标设备上的任何外部命令（光猫 busybox 无 awk 差异）。
func NormalizeBandwidth(results []check.Result) {
	keys := []string{"up", "down", "up_mbps", "down_mbps", "up-mbps", "down-mbps"}
	changed := 0
	for i := range results {
		p := results[i].Proxy
		if p == nil {
			continue
		}
		typ := strings.ToLower(getStr(p, "type"))
		if typ != "hysteria" && typ != "hysteria2" && typ != "hy2" {
			continue
		}
		for _, k := range keys {
			v, ok := p[k]
			if !ok || v == nil {
				continue
			}
			s, isStr := v.(string)
			if !isStr {
				continue // int/float 本身就是干净数字
			}
			ns := normalizeBandwidthVal(s)
			if ns != s {
				p[k] = ns
				changed++
			}
		}
	}
	if changed > 0 {
		slog.Info("精简版补丁: 已规范化带宽单位", "字段数", changed)
	}
}
