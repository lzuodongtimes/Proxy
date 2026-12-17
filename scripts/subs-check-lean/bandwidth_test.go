package save

import (
	"testing"

	"github.com/beck-8/subs-check/check"
)

func TestNormalizeBandwidthVal(t *testing.T) {
	cases := []struct {
		in   string
		want string
	}{
		{"11 Mbps", "11"},
		{"55 Mbps", "55"},
		{"20Mb/s", "20"},
		{"1Gbps", "1"},
		{"50 M", "50"},
		{"11.5 Mbps", "11.5"},
		{" 11 Mbps ", "11"},
		{"11", "11"},        // 纯数字不动
		{"", ""},            // 空值不动
		{"auto", "auto"},    // 非数字开头不动
		{"11-20 Mbps", "11-20 Mbps"}, // 数字后非空白/字母（'-'）不动
	}
	for _, c := range cases {
		if got := normalizeBandwidthVal(c.in); got != c.want {
			t.Errorf("normalizeBandwidthVal(%q) = %q, want %q", c.in, got, c.want)
		}
	}
}

func TestNormalizeBandwidth(t *testing.T) {
	results := []check.Result{
		// hysteria 脏值：应清洗
		{Proxy: map[string]any{
			"type": "hysteria", "name": "FR_3",
			"up": "11 Mbps", "down": "55 Mbps",
		}},
		// hysteria2 脏值：应清洗
		{Proxy: map[string]any{
			"type": "hysteria2", "name": "HY2_BAD",
			"up": "20Mb/s", "down_mbps": "1Gbps",
		}},
		// 干净值：不应改动
		{Proxy: map[string]any{
			"type": "hysteria", "name": "GB_1",
			"up": "11", "down": 55,
		}},
		// 非 hysteria 节点：即使带单位也不动
		{Proxy: map[string]any{
			"type": "vmess", "name": "VM",
			"up": "11 Mbps",
		}},
	}

	NormalizeBandwidth(results)

	// hysteria FR_3
	if got := results[0].Proxy["up"]; got != "11" {
		t.Errorf("FR_3 up = %v, want 11", got)
	}
	if got := results[0].Proxy["down"]; got != "55" {
		t.Errorf("FR_3 down = %v, want 55", got)
	}
	// hysteria2
	if got := results[1].Proxy["up"]; got != "20" {
		t.Errorf("HY2 up = %v, want 20", got)
	}
	if got := results[1].Proxy["down_mbps"]; got != "1" {
		t.Errorf("HY2 down_mbps = %v, want 1", got)
	}
	// 干净值不动
	if got := results[2].Proxy["up"]; got != "11" {
		t.Errorf("GB_1 up = %v, want 11 (unchanged)", got)
	}
	if got := results[2].Proxy["down"]; got != 55 {
		t.Errorf("GB_1 down = %v, want 55 (int unchanged)", got)
	}
	// 非 hysteria 不动
	if got := results[3].Proxy["up"]; got != "11 Mbps" {
		t.Errorf("VM up = %v, want 11 Mbps (unchanged)", got)
	}
}
