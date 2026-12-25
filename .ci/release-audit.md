# release audit 2026-12-25T08:57:24Z

## releases (id draft assets updated names)
subs-check-lean-arm64 | id=488133064 draft=false assets=2 created=2026-12-18T15:28:33Z updated=2026-12-18T15:59:11Z names=[subs-check-lean-arm64.tar.gz,subs-check-lean-arm64.tar.gz.sha256]

## proxy tags
proxy-orig-zwrt-6.12.118
proxy-orig-rtl9617c-6.18.68
proxy-orig-g100s-fcm-7.3.7
proxy-orig-g100s-7.3.10
proxy-orig-g100s-7.3.8
proxy-orig-an758x-6.18.67


===== run 51734854709
completed success :: check-upstream:completed/success ; prepare-source:completed/success ; build:completed/success ; release:completed/success
check-upstream	UNKNOWN STEP	2026-12-25T05:50:51.2800967Z Deleting the contents of '/home/runner/work/Proxy/Proxy'
build	Checkout (诊断要写回仓库)	2026-12-25T05:51:26.5056426Z Deleting the contents of '/home/runner/work/Proxy/Proxy'
build	Verify per-panel bundle apks	2026-12-25T08:36:35.0885232Z ^[[36;1mecho "整合包数量：$n"^[[0m
build	Verify per-panel bundle apks	2026-12-25T08:36:35.1353202Z 整合包数量：5
release	Collect bundle apks	2026-12-25T08:37:25.9839315Z ^[[36;1mecho "整合包数量: $n"^[[0m
release	Collect bundle apks	2026-12-25T08:37:25.9839560Z ^[[36;1mecho "bundle_count=$n" >> "$GITHUB_OUTPUT"^[[0m
release	Collect bundle apks	2026-12-25T08:37:25.9840146Z ^[[36;1m  echo "::error::本轮没有任何 proxy-bundle apk，拒绝发布（避免用源码包/散包覆盖 release）"^[[0m
release	Collect bundle apks	2026-12-25T08:37:26.1132220Z 整合包数量: 5
release	Publish release with source	2026-12-25T08:37:29.7026575Z ^[[36;1m[ -n "${KV}" ] || { echo "::error::KV 为空，拒绝发布"; exit 1; }^[[0m
release	Publish release with source	2026-12-25T08:37:29.7034792Z ^[[36;1m[ "${#FILES[@]}" -gt 0 ] || { echo "::error::没有可发布的 bundle/源码产物"; exit 1; }^[[0m
release	Publish release with source	2026-12-25T08:37:29.7040285Z ^[[36;1mecho "release 清理完成，当前资产："^[[0m
release	Publish release with source	2026-12-25T08:37:29.7169665Z 发布 6 个产物到 proxy-orig-an758x-6.18.67
release	Publish release with source	2026-12-25T08:38:39.9631523Z release 清理完成，当前资产：

===== run 51733511953
completed success :: check-upstream:completed/success ; prepare-source:completed/success ; build:completed/success ; release:completed/success
check-upstream	UNKNOWN STEP	2026-12-25T05:40:04.9293318Z Deleting the contents of '/home/runner/work/Proxy/Proxy'
build	Checkout	2026-12-25T05:40:31.9186191Z Deleting the contents of '/home/runner/work/Proxy/Proxy'
build	Verify bundles	2026-12-25T08:21:17.1350140Z ^[[36;1mecho "整合包数量: $n"^[[0m
build	Verify bundles	2026-12-25T08:21:17.1724211Z 整合包数量: 5
release	Collect bundle apks	2026-12-25T08:21:37.8207323Z ^[[36;1mecho "整合包数量: $(find final-release -type f -name 'proxy-bundle-*.apk' | wc -l)"^[[0m
release	Collect bundle apks	2026-12-25T08:21:37.9464889Z 整合包数量: 5
release	Publish release with source	2026-12-25T08:21:40.1368998Z ^[[36;1m[ -n "${KV}" ] || { echo "::error::KV 为空，拒绝发布"; exit 1; }^[[0m
release	Publish release with source	2026-12-25T08:21:40.1444996Z ^[[36;1m[ "${#FILES[@]}" -gt 0 ] || { echo "::error::没有可发布的产物"; exit 1; }^[[0m
release	Publish release with source	2026-12-25T08:21:40.1450993Z ^[[36;1mecho "发布完成，当前资产："^[[0m
release	Publish release with source	2026-12-25T08:21:40.1617684Z 发布 6 个产物到 proxy-orig-zwrt-6.12.118
release	Publish release with source	2026-12-25T08:22:05.2564878Z 发布完成，当前资产：

===== run 51733511944
completed success :: check-upstream:completed/success ; prepare-source:completed/success ; build:completed/success ; release:completed/success
check-upstream	UNKNOWN STEP	2026-12-25T05:40:03.9794604Z Deleting the contents of '/home/runner/work/Proxy/Proxy'
build	Checkout	2026-12-25T05:40:29.4771642Z Deleting the contents of '/home/runner/work/Proxy/Proxy'
build	Verify bundles	2026-12-25T08:34:33.7809197Z ^[[36;1mecho "整合包数量: $n"^[[0m
build	Verify bundles	2026-12-25T08:34:33.8274359Z 整合包数量: 5
release	Collect bundle apks	2026-12-25T08:34:56.4573185Z ^[[36;1mecho "整合包数量: $(find final-release -type f -name 'proxy-bundle-*.apk' | wc -l)"^[[0m
release	Collect bundle apks	2026-12-25T08:34:56.5805731Z 整合包数量: 5
release	Publish release with source	2026-12-25T08:34:58.1600414Z ^[[36;1m[ -n "${KV}" ] || { echo "::error::KV 为空，拒绝发布"; exit 1; }^[[0m
release	Publish release with source	2026-12-25T08:34:58.1665689Z ^[[36;1m[ "${#FILES[@]}" -gt 0 ] || { echo "::error::没有可发布的产物"; exit 1; }^[[0m
release	Publish release with source	2026-12-25T08:34:58.1669391Z ^[[36;1mecho "发布完成，当前资产："^[[0m
release	Publish release with source	2026-12-25T08:34:58.1799614Z 发布 6 个产物到 proxy-orig-rtl9617c-6.18.68
release	Publish release with source	2026-12-25T08:35:21.1354510Z 发布完成，当前资产：

===== run 51733511932
in_progress  :: check-upstream:completed/success ; prepare-source:completed/success ; build:in_progress/

===== run 51733511922
completed success :: check-upstream:completed/success ; prepare-source:completed/success ; build:completed/success ; release:completed/success
check-upstream	UNKNOWN STEP	2026-12-25T05:40:04.2188793Z Deleting the contents of '/home/runner/work/Proxy/Proxy'
build	UNKNOWN STEP	2026-12-25T05:40:30.1768465Z Deleting the contents of '/home/runner/work/Proxy/Proxy'
build	UNKNOWN STEP	2026-12-25T07:42:13.3421868Z ^[[36;1mecho "整合包数量: $n"^[[0m
build	UNKNOWN STEP	2026-12-25T07:42:13.3987729Z 整合包数量: 5
release	UNKNOWN STEP	2026-12-25T07:45:49.4329343Z ^[[36;1mecho "整合包数量: $(find final-release -type f -name 'proxy-bundle-*.apk' | wc -l)"^[[0m
release	UNKNOWN STEP	2026-12-25T07:45:49.9554811Z 整合包数量: 5
release	UNKNOWN STEP	2026-12-25T07:45:57.3309949Z ^[[36;1m[ -n "${KV}" ] || { echo "::error::KV 为空，拒绝发布"; exit 1; }^[[0m
release	UNKNOWN STEP	2026-12-25T07:45:57.3320925Z ^[[36;1m[ "${#FILES[@]}" -gt 0 ] || { echo "::error::没有可发布的产物"; exit 1; }^[[0m
release	UNKNOWN STEP	2026-12-25T07:45:57.3326697Z ^[[36;1mecho "发布完成，当前资产："^[[0m
release	UNKNOWN STEP	2026-12-25T07:45:57.3448561Z 发布 6 个产物到 proxy-orig-g100s-fcm-7.3.7
release	UNKNOWN STEP	2026-12-25T07:46:21.0797601Z 发布完成，当前资产：

===== run 51736805644
in_progress  :: check-upstream:completed/success ; prepare-source:completed/success ; build:in_progress/

===== run 51739902543
in_progress  :: check-upstream:completed/success ; prepare-source:completed/success ; build:in_progress/

===== run 51742770551
in_progress  :: check-upstream:completed/success ; prepare-source:completed/success ; build:in_progress/

===== run 51743017899
pending  :: 

===== run 51744266199
completed success :: check-upstream:completed/success ; prepare-source:completed/skipped ; build:completed/skipped ; release:completed/skipped
check-upstream	UNKNOWN STEP	2026-12-25T07:48:07.2022604Z Deleting the contents of '/home/runner/work/Proxy/Proxy'

## release-slim recent runs
51506578487 2026-12-24T04:09:28Z completed/success
