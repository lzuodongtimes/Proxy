package save

import (
	"testing"

	"github.com/beck-8/subs-check/check"
	"github.com/metacubex/mihomo/common/convert"
)

// TestBuildBase64SubscriptionRoundTrip 用 mihomo 自己的订阅解析器反向校验：
// 节点 map -> 分享链接 -> base64 -> mihomo ConvertsV2Ray，字段必须能还原。
func TestBuildBase64SubscriptionRoundTrip(t *testing.T) {
	proxies := []map[string]any{
		{
			"type":     "ss",
			"name":     "SS节点",
			"server":   "1.2.3.4",
			"port":     "8388",
			"cipher":   "aes-256-gcm",
			"password": "sspass",
		},
		{
			"type":             "vmess",
			"name":             "VMess节点",
			"server":           "vm.example.com",
			"port":             "443",
			"uuid":             "11111111-2222-3333-4444-555555555555",
			"alterId":          0,
			"cipher":           "auto",
			"tls":              true,
			"servername":       "sni.example.com",
			"network":          "ws",
			"ws-opts": map[string]any{
				"path":    "/ws",
				"headers": map[string]any{"Host": "h.example.com"},
			},
		},
		{
			"type":               "vless",
			"name":               "VLESS节点",
			"server":             "vl.example.com",
			"port":               "443",
			"uuid":               "aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee",
			"tls":                true,
			"servername":         "www.example.com",
			"client-fingerprint": "chrome",
			"network":            "tcp",
			"flow":               "xtls-rprx-vision",
			"reality-opts": map[string]any{
				"public-key": "PUBKEY123",
				"short-id":   "abcd",
			},
		},
		{
			"type":             "trojan",
			"name":             "Trojan节点",
			"server":           "tj.example.com",
			"port":             "443",
			"password":         "tpass",
			"sni":              "tj-sni.example.com",
			"skip-cert-verify": true,
			"network":          "ws",
			"ws-opts": map[string]any{
				"path":    "/tr",
				"headers": map[string]any{"Host": "tr-host.example.com"},
			},
		},
		{
			"type":             "hysteria2",
			"name":             "HY2节点",
			"server":           "hy.example.com",
			"port":             "443",
			"password":         "hy2pass",
			"sni":              "hy.example.com",
			"obfs":             "salamander",
			"obfs-password":    "opass",
			"skip-cert-verify": true,
		},
		{
			"type":             "hysteria",
			"name":             "HY1节点",
			"server":           "hy1.example.com",
			"port":             "8443",
			"auth_str":         "hauth",
			"sni":              "hy1.example.com",
			"obfs":             "xplus",
			"protocol":         "udp",
			"up":               "10",
			"down":             "50",
			"skip-cert-verify": true,
		},
		{
			"type":                  "tuic",
			"name":                  "TUIC节点",
			"server":                "tuic.example.com",
			"port":                  "443",
			"uuid":                  "12345678-1234-1234-1234-123456789012",
			"password":              "tuicpass",
			"congestion-controller": "bbr",
			"udp-relay-mode":        "native",
			"sni":                   "tuic.example.com",
		},
		{
			"type":             "anytls",
			"name":             "AnyTLS节点",
			"server":           "at.example.com",
			"port":             "443",
			"password":         "atpass",
			"sni":              "at.example.com",
			"skip-cert-verify": true,
		},
	}

	results := make([]check.Result, 0, len(proxies))
	for _, p := range proxies {
		results = append(results, check.Result{Proxy: p})
	}

	data := BuildBase64Subscription(results)
	if len(data) == 0 {
		t.Fatal("BuildBase64Subscription 返回空")
	}

	parsed, err := convert.ConvertsV2Ray(data)
	if err != nil {
		t.Fatalf("mihomo 解析失败: %v", err)
	}
	if len(parsed) != len(proxies) {
		t.Fatalf("数量不一致: 期望 %d 实际 %d", len(proxies), len(parsed))
	}

	for i, want := range proxies {
		got := parsed[i]
		for _, key := range []string{"type", "server", "port"} {
			if got[key] != want[key] {
				t.Errorf("[%d] %s 不一致: 期望 %v 实际 %v", i, key, want[key], got[key])
			}
		}
	}

	// 抽检关键字段
	checks := []struct {
		idx  int
		key  string
		want string
	}{
		{0, "cipher", "aes-256-gcm"},
		{0, "password", "sspass"},
		{1, "uuid", "11111111-2222-3333-4444-555555555555"},
		{1, "servername", "sni.example.com"},
		{1, "network", "ws"},
		{2, "uuid", "aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee"},
		{2, "servername", "www.example.com"},
		{2, "flow", "xtls-rprx-vision"},
		{3, "password", "tpass"},
		{3, "sni", "tj-sni.example.com"},
		{4, "password", "hy2pass"},
		{4, "obfs", "salamander"},
		{4, "obfs-password", "opass"},
		{5, "auth_str", "hauth"},
		{5, "obfs", "xplus"},
		{6, "uuid", "12345678-1234-1234-1234-123456789012"},
		{6, "password", "tuicpass"},
		{6, "congestion-controller", "bbr"},
		{7, "sni", "at.example.com"},
	}
	for _, c := range checks {
		if got := anyToStr(parsed[c.idx][c.key]); got != c.want {
			t.Errorf("[%d] %s 不一致: 期望 %q 实际 %q", c.idx, c.key, c.want, got)
		}
	}
}

func TestBuildBase64SubscriptionSkipsUnsupported(t *testing.T) {
	results := []check.Result{
		{Proxy: map[string]any{"type": "wireguard", "name": "wg", "server": "1.1.1.1", "port": "51820"}},
		{Proxy: map[string]any{"type": "ss", "name": "ok", "server": "2.2.2.2", "port": "8388", "cipher": "aes-128-gcm", "password": "x"}},
	}
	data := BuildBase64Subscription(results)
	if len(data) == 0 {
		t.Fatal("应至少导出一个 ss 节点")
	}
	parsed, err := convert.ConvertsV2Ray(data)
	if err != nil {
		t.Fatalf("mihomo 解析失败: %v", err)
	}
	if len(parsed) != 1 || parsed[0]["server"] != "2.2.2.2" {
		t.Fatalf("应只导出 ss 节点，实际: %v", parsed)
	}
}
