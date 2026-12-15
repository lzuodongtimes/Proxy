package save

import (
	"encoding/base64"
	"encoding/json"
	"fmt"
	"log/slog"
	"net"
	"net/url"
	"strconv"
	"strings"

	"github.com/beck-8/subs-check/check"
)

// BuildBase64Subscription 是精简版（未内嵌 Node.js / Sub-Store）的替代导出：
// 把检测通过的节点转成 V2Ray 分享链接（ss/vmess/vless/trojan/hysteria2/...），
// 再用标准 base64 编码成一份给小火箭 / v2rayN / NekoBox 等客户端用的订阅。
// 返回 nil 表示没有可导出的节点。
func BuildBase64Subscription(results []check.Result) []byte {
	links := make([]string, 0, len(results))
	skippedTypes := map[string]int{}
	for i := range results {
		if results[i].Proxy == nil {
			continue
		}
		link := proxyToShareLink(results[i].Proxy)
		if link == "" {
			t := getStr(results[i].Proxy, "type")
			if t == "" {
				t = "unknown"
			}
			skippedTypes[t]++
			continue
		}
		links = append(links, link)
	}
	if len(skippedTypes) > 0 {
		slog.Warn("精简版导出 base64 时跳过了不支持的节点类型", "types", skippedTypes)
	}
	if len(links) == 0 {
		return nil
	}
	return []byte(base64.StdEncoding.EncodeToString([]byte(strings.Join(links, "\n"))))
}

func proxyToShareLink(p map[string]any) string {
	typ := strings.ToLower(getStr(p, "type"))
	switch typ {
	case "ss":
		return ssLink(p)
	case "ssr":
		return ssrLink(p)
	case "vmess":
		return vmessLink(p)
	case "vless":
		return vlessLink(p)
	case "trojan":
		return trojanLink(p)
	case "hysteria2", "hy2":
		return hysteria2Link(p)
	case "hysteria":
		return hysteriaLink(p)
	case "tuic":
		return tuicLink(p)
	case "anytls":
		return anytlsLink(p)
	default:
		return ""
	}
}

// ---------- 通用小工具 ----------

func anyToStr(v any) string {
	switch x := v.(type) {
	case nil:
		return ""
	case string:
		return x
	case bool:
		if x {
			return "true"
		}
		return "false"
	case int:
		return strconv.Itoa(x)
	case int64:
		return strconv.FormatInt(x, 10)
	case uint16:
		return strconv.FormatUint(uint64(x), 10)
	case float64:
		if x == float64(int64(x)) {
			return strconv.FormatInt(int64(x), 10)
		}
		return strconv.FormatFloat(x, 'f', -1, 64)
	case json.Number:
		return x.String()
	default:
		return fmt.Sprint(x)
	}
}

func getStr(m map[string]any, keys ...string) string {
	for _, k := range keys {
		if v, ok := m[k]; ok {
			if s := anyToStr(v); s != "" {
				return s
			}
		}
	}
	return ""
}

func getBool(m map[string]any, key string) bool {
	if v, ok := m[key]; ok {
		switch x := v.(type) {
		case bool:
			return x
		case string:
			b, _ := strconv.ParseBool(x)
			return b
		}
	}
	return false
}

func getMap(m map[string]any, key string) map[string]any {
	if v, ok := m[key]; ok {
		if mm, ok := v.(map[string]any); ok {
			return mm
		}
		if mm, ok := v.(map[any]any); ok {
			out := make(map[string]any, len(mm))
			for k, vv := range mm {
				out[anyToStr(k)] = vv
			}
			return out
		}
	}
	return nil
}

func getSlice(m map[string]any, key string) []string {
	if v, ok := m[key]; ok {
		switch xs := v.(type) {
		case []string:
			return xs
		case []any:
			out := make([]string, 0, len(xs))
			for _, it := range xs {
				if s := anyToStr(it); s != "" {
					out = append(out, s)
				}
			}
			return out
		case string:
			if xs != "" {
				return []string{xs}
			}
		}
	}
	return nil
}

func hostPort(p map[string]any) (string, bool) {
	server := getStr(p, "server")
	port := getStr(p, "port")
	if server == "" || port == "" {
		return "", false
	}
	return net.JoinHostPort(server, port), true
}

func frag(name string) string {
	if name == "" {
		return ""
	}
	// '+' 在 fragment 里部分客户端不认，换成 %20
	return "#" + strings.ReplaceAll(url.QueryEscape(name), "+", "%20")
}

func joinQuery(q url.Values) string {
	s := q.Encode()
	if s == "" {
		return ""
	}
	return "?" + s
}

// headerHost 读取 ws-opts.headers 里的 Host（可能是 string 或 []any）
func headerHost(headers map[string]any) string {
	if headers == nil {
		return ""
	}
	for k, v := range headers {
		if strings.EqualFold(k, "host") {
			if s := anyToStr(v); s != "" {
				return s
			}
			if xs, ok := v.([]any); ok && len(xs) > 0 {
				return anyToStr(xs[0])
			}
			if xs, ok := v.([]string); ok && len(xs) > 0 {
				return xs[0]
			}
		}
	}
	return ""
}

// wsTransport 从节点里解析 ws 的 path/host 以及是否 httpupgrade
func wsTransport(p map[string]any) (host, path string, httpUpgrade bool) {
	ws := getMap(p, "ws-opts")
	if ws == nil {
		return "", "", false
	}
	path = getStr(ws, "path")
	host = headerHost(getMap(ws, "headers"))
	if host == "" {
		host = getStr(ws, "host")
	}
	if getBool(ws, "v2ray-http-upgrade") {
		httpUpgrade = true
	}
	return host, path, httpUpgrade
}

// ---------- 各协议链接 ----------

func ssLink(p map[string]any) string {
	hp, ok := hostPort(p)
	if !ok {
		return ""
	}
	cipher := getStr(p, "cipher", "method")
	password := getStr(p, "password")
	if cipher == "" {
		return ""
	}
	userinfo := base64.RawURLEncoding.EncodeToString([]byte(cipher + ":" + password))
	q := url.Values{}
	if plugin := getStr(p, "plugin"); plugin != "" {
		opts := getMap(p, "plugin-opts")
		switch plugin {
		case "obfs":
			parts := []string{"obfs-local"}
			if mode := getStr(opts, "mode"); mode != "" {
				parts = append(parts, "obfs="+mode)
			}
			if host := getStr(opts, "host"); host != "" {
				parts = append(parts, "obfs-host="+host)
			}
			q.Set("plugin", strings.Join(parts, ";"))
		case "v2ray-plugin":
			parts := []string{"v2ray-plugin"}
			if mode := getStr(opts, "mode"); mode != "" {
				parts = append(parts, "mode="+mode)
			}
			if getBool(opts, "tls") {
				parts = append(parts, "tls")
			}
			if host := getStr(opts, "host"); host != "" {
				parts = append(parts, "host="+host)
			}
			if path := getStr(opts, "path"); path != "" {
				parts = append(parts, "path="+path)
			}
			q.Set("plugin", strings.Join(parts, ";"))
		}
	}
	// SIP002: ss://base64(method:password)@host:port/?plugin=...#name
	link := "ss://" + userinfo + "@" + hp + "/"
	if enc := joinQuery(q); enc != "" {
		link += enc
	}
	return link + frag(getStr(p, "name"))
}

func ssrLink(p map[string]any) string {
	cipher := getStr(p, "cipher")
	protocol := getStr(p, "protocol", "protocol-param")
	if protocol == "" {
		protocol = "origin"
	}
	obfs := getStr(p, "obfs")
	if obfs == "" {
		obfs = "plain"
	}
	password := getStr(p, "password")
	server := getStr(p, "server")
	port := getStr(p, "port")
	if cipher == "" || server == "" || port == "" {
		return ""
	}
	body := fmt.Sprintf("%s:%s:%s:%s:%s:%s", server, port, protocol, cipher, obfs,
		base64.RawURLEncoding.EncodeToString([]byte(password)))
	q := url.Values{}
	if s := getStr(p, "obfs-param"); s != "" {
		q.Set("obfsparam", base64.RawURLEncoding.EncodeToString([]byte(s)))
	}
	if s := getStr(p, "protocol-param"); s != "" {
		q.Set("protoparam", base64.RawURLEncoding.EncodeToString([]byte(s)))
	}
	if s := getStr(p, "name"); s != "" {
		q.Set("remarks", base64.RawURLEncoding.EncodeToString([]byte(s)))
	}
	raw := body + "/?"
	if enc := q.Encode(); enc != "" {
		raw += enc
	}
	return "ssr://" + base64.RawURLEncoding.EncodeToString([]byte(raw))
}

func vmessLink(p map[string]any) string {
	server := getStr(p, "server")
	port := getStr(p, "port")
	uuid := getStr(p, "uuid")
	if server == "" || port == "" || uuid == "" {
		return ""
	}
	network := strings.ToLower(getStr(p, "network"))
	if network == "" {
		network = "tcp"
	}
	netType := getStr(p, "type")
	host, path := "", ""
	headerType := "none"
	switch network {
	case "ws":
		h, pa, up := wsTransport(p)
		host, path = h, pa
		if up {
			network = "httpupgrade"
		}
		if netType != "" {
			headerType = netType
		}
	case "grpc":
		grpcOpts := getMap(p, "grpc-opts")
		path = getStr(grpcOpts, "grpc-service-name")
		headerType = "gun"
	case "h2":
		h2 := getMap(p, "h2-opts")
		path = getStr(h2, "path")
		if hs := getSlice(h2, "host"); len(hs) > 0 {
			host = hs[0]
		}
	case "http":
		httpOpts := getMap(p, "http-opts")
		if ps := getSlice(httpOpts, "path"); len(ps) > 0 {
			path = ps[0]
		}
		host = headerHost(getMap(httpOpts, "headers"))
		network = "tcp"
		headerType = "http"
	case "xhttp":
		xo := getMap(p, "xhttp-opts")
		path = getStr(xo, "path")
		host = getStr(xo, "host")
	}
	tls := ""
	if getBool(p, "tls") {
		tls = "tls"
	}
	sni := getStr(p, "servername", "sni")
	alpn := strings.Join(getSlice(p, "alpn"), ",")
	fp := getStr(p, "client-fingerprint", "fingerprint")
	scy := getStr(p, "cipher")
	if scy == "" {
		scy = "auto"
	}
	aid := getStr(p, "alterId")
	if aid == "" {
		aid = "0"
	}
	values := map[string]any{
		"v":    "2",
		"ps":   getStr(p, "name"),
		"add":  server,
		"port": port,
		"id":   uuid,
		"aid":  aid,
		"scy":  scy,
		"net":  network,
		"type": headerType,
		"host": host,
		"path": path,
		"tls":  tls,
		"sni":  sni,
		"alpn": alpn,
		"fp":   fp,
	}
	raw, err := json.Marshal(values)
	if err != nil {
		return ""
	}
	return "vmess://" + base64.StdEncoding.EncodeToString(raw)
}

func vlessLink(p map[string]any) string {
	hp, ok := hostPort(p)
	if !ok {
		return ""
	}
	uuid := getStr(p, "uuid")
	if uuid == "" {
		return ""
	}
	q := url.Values{}
	enc := getStr(p, "encryption")
	if enc == "" {
		enc = "none"
	}
	q.Set("encryption", enc)
	if flow := getStr(p, "flow"); flow != "" {
		q.Set("flow", flow)
	}
	reality := getMap(p, "reality-opts")
	security := "none"
	if reality != nil {
		security = "reality"
	} else if getBool(p, "tls") {
		security = "tls"
	}
	if security != "none" {
		q.Set("security", security)
		if sni := getStr(p, "servername", "sni"); sni != "" {
			q.Set("sni", sni)
		}
		if fp := getStr(p, "client-fingerprint", "fingerprint"); fp != "" {
			q.Set("fp", fp)
		}
		if alpn := strings.Join(getSlice(p, "alpn"), ","); alpn != "" {
			q.Set("alpn", alpn)
		}
	}
	if reality != nil {
		if pbk := getStr(reality, "public-key"); pbk != "" {
			q.Set("pbk", pbk)
		}
		if sid := getStr(reality, "short-id"); sid != "" {
			q.Set("sid", sid)
		}
	}
	network := strings.ToLower(getStr(p, "network"))
	if network == "" {
		network = "tcp"
	}
	switch network {
	case "ws":
		h, pa, up := wsTransport(p)
		q.Set("type", network)
		if host := h; host != "" {
			q.Set("host", host)
		}
		if pa != "" {
			q.Set("path", pa)
		}
		if up {
			q.Set("type", "httpupgrade")
		}
	case "grpc":
		q.Set("type", "grpc")
		grpcOpts := getMap(p, "grpc-opts")
		if sn := getStr(grpcOpts, "grpc-service-name"); sn != "" {
			q.Set("serviceName", sn)
		}
	case "h2":
		q.Set("type", "http")
		h2 := getMap(p, "h2-opts")
		if pa := getStr(h2, "path"); pa != "" {
			q.Set("path", pa)
		}
		if hs := getSlice(h2, "host"); len(hs) > 0 {
			q.Set("host", hs[0])
		}
	case "http":
		q.Set("type", "tcp")
		q.Set("headerType", "http")
		httpOpts := getMap(p, "http-opts")
		if ps := getSlice(httpOpts, "path"); len(ps) > 0 {
			q.Set("path", ps[0])
		}
		if host := headerHost(getMap(httpOpts, "headers")); host != "" {
			q.Set("host", host)
		}
	case "xhttp":
		q.Set("type", "xhttp")
		xo := getMap(p, "xhttp-opts")
		if pa := getStr(xo, "path"); pa != "" {
			q.Set("path", pa)
		}
		if host := getStr(xo, "host"); host != "" {
			q.Set("host", host)
		}
		if mode := getStr(xo, "mode"); mode != "" {
			q.Set("mode", mode)
		}
	default:
		if network != "tcp" {
			q.Set("type", network)
		}
	}
	link := "vless://" + url.PathEscape(uuid) + "@" + hp + joinQuery(q)
	return link + frag(getStr(p, "name"))
}

func trojanLink(p map[string]any) string {
	hp, ok := hostPort(p)
	if !ok {
		return ""
	}
	password := getStr(p, "password")
	if password == "" {
		return ""
	}
	q := url.Values{}
	q.Set("security", "tls")
	if sni := getStr(p, "sni", "servername"); sni != "" {
		q.Set("sni", sni)
	}
	if getBool(p, "skip-cert-verify") {
		q.Set("allowInsecure", "1")
	}
	if alpn := strings.Join(getSlice(p, "alpn"), ","); alpn != "" {
		q.Set("alpn", alpn)
	}
	if fp := getStr(p, "client-fingerprint", "fingerprint"); fp != "" {
		q.Set("fp", fp)
	}
	network := strings.ToLower(getStr(p, "network"))
	if network == "" {
		network = "tcp"
	}
	switch network {
	case "ws":
		h, pa, up := wsTransport(p)
		q.Set("type", "ws")
		if h != "" {
			q.Set("host", h)
		}
		if pa != "" {
			q.Set("path", pa)
		}
		if up {
			q.Set("type", "httpupgrade")
		}
	case "grpc":
		q.Set("type", "grpc")
		grpcOpts := getMap(p, "grpc-opts")
		if sn := getStr(grpcOpts, "grpc-service-name"); sn != "" {
			q.Set("serviceName", sn)
		}
	default:
		if network != "tcp" {
			q.Set("type", network)
		}
	}
	link := "trojan://" + url.PathEscape(password) + "@" + hp + joinQuery(q)
	return link + frag(getStr(p, "name"))
}

func hysteria2Link(p map[string]any) string {
	server := getStr(p, "server")
	port := getStr(p, "port")
	if server == "" || port == "" {
		return ""
	}
	host := net.JoinHostPort(server, port)
	if ports := getStr(p, "ports"); ports != "" {
		host = net.JoinHostPort(server, ports)
	}
	q := url.Values{}
	if sni := getStr(p, "sni", "servername"); sni != "" {
		q.Set("sni", sni)
	}
	if obfs := getStr(p, "obfs"); obfs != "" {
		q.Set("obfs", obfs)
		if op := getStr(p, "obfs-password"); op != "" {
			q.Set("obfs-password", op)
		}
	}
	if getBool(p, "skip-cert-verify") {
		q.Set("insecure", "1")
	}
	if alpn := strings.Join(getSlice(p, "alpn"), ","); alpn != "" {
		q.Set("alpn", alpn)
	}
	if fp := getStr(p, "fingerprint"); fp != "" {
		q.Set("pinSHA256", fp)
	}
	userinfo := ""
	if password := getStr(p, "password", "auth"); password != "" {
		userinfo = url.PathEscape(password) + "@"
	}
	return "hysteria2://" + userinfo + host + joinQuery(q) + frag(getStr(p, "name"))
}

func hysteriaLink(p map[string]any) string {
	hp, ok := hostPort(p)
	if !ok {
		return ""
	}
	q := url.Values{}
	if auth := getStr(p, "auth_str", "auth-str", "auth"); auth != "" {
		q.Set("auth", auth)
	}
	if sni := getStr(p, "sni", "servername"); sni != "" {
		q.Set("peer", sni)
	}
	if obfs := getStr(p, "obfs"); obfs != "" {
		q.Set("obfs", obfs)
	}
	if protocol := getStr(p, "protocol"); protocol != "" {
		q.Set("protocol", protocol)
	}
	if up := getStr(p, "up"); up != "" {
		q.Set("upmbps", up)
	}
	if down := getStr(p, "down"); down != "" {
		q.Set("downmbps", down)
	}
	if alpn := strings.Join(getSlice(p, "alpn"), ","); alpn != "" {
		q.Set("alpn", alpn)
	}
	if getBool(p, "skip-cert-verify") {
		q.Set("insecure", "1")
	}
	return "hysteria://" + hp + joinQuery(q) + frag(getStr(p, "name"))
}

func tuicLink(p map[string]any) string {
	hp, ok := hostPort(p)
	if !ok {
		return ""
	}
	uuid := getStr(p, "uuid")
	password := getStr(p, "password")
	token := getStr(p, "token")
	var userinfo string
	if uuid != "" {
		userinfo = url.PathEscape(uuid)
		if password != "" {
			userinfo += ":" + url.PathEscape(password)
		}
		userinfo += "@"
	} else if token != "" {
		userinfo = url.PathEscape(token) + "@"
	} else {
		return ""
	}
	q := url.Values{}
	if cc := getStr(p, "congestion-controller"); cc != "" {
		q.Set("congestion_control", cc)
	}
	if mode := getStr(p, "udp-relay-mode"); mode != "" {
		q.Set("udp_relay_mode", mode)
	}
	if sni := getStr(p, "sni", "servername"); sni != "" {
		q.Set("sni", sni)
	}
	if getBool(p, "disable-sni") {
		q.Set("disable_sni", "1")
	}
	if alpn := strings.Join(getSlice(p, "alpn"), ","); alpn != "" {
		q.Set("alpn", alpn)
	}
	if getBool(p, "skip-cert-verify") {
		q.Set("allow_insecure", "1")
	}
	return "tuic://" + userinfo + hp + joinQuery(q) + frag(getStr(p, "name"))
}

func anytlsLink(p map[string]any) string {
	hp, ok := hostPort(p)
	if !ok {
		return ""
	}
	password := getStr(p, "password")
	username := getStr(p, "username")
	if password == "" && username == "" {
		return ""
	}
	userinfo := ""
	if username != "" && username != password {
		userinfo = url.PathEscape(username) + ":" + url.PathEscape(password) + "@"
	} else if password != "" {
		userinfo = url.PathEscape(password) + "@"
	} else {
		userinfo = url.PathEscape(username) + "@"
	}
	q := url.Values{}
	if sni := getStr(p, "sni", "servername"); sni != "" {
		q.Set("sni", sni)
	}
	if getBool(p, "skip-cert-verify") {
		q.Set("insecure", "1")
	}
	if fp := getStr(p, "fingerprint", "client-fingerprint"); fp != "" {
		q.Set("hpkp", fp)
	}
	return "anytls://" + userinfo + hp + joinQuery(q) + frag(getStr(p, "name"))
}
