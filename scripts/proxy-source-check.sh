#!/bin/bash
# Proxy 代理包巡检：比对「基座上游 HEAD + 第三方插件 feed HEAD」组合指纹。
# 任一来源变化 -> should_build=true；指纹与上一轮相同 -> 跳过。
# 上游不可达时回退本线上次 Release 记录的 SHA；都没有则冻结本轮。
#
# 必需环境变量：
#   REPO            owner/name（本仓库）
#   UPSTREAM_URL    基座上游 git url
#   UPSTREAM_BRANCH 基座分支 / ref（可为 40 位 commit）
#   FW_TAG_PREFIX   本线 Release 标签前缀（用于只读本线历史 Release）
#   BASE_KEY        基座 SHA 在 Release 正文里的标签，如 fcm_sha
#   PLUGIN_FEEDS    第三方插件 feed，分号分隔 `name|url|ref`；ref 留空探 HEAD
#   EVENT_NAME      github.event_name
#
# 写入 GITHUB_OUTPUT：state / should_build / upstream_sha / upstream_short_sha /
#   source_mode / build_date / fp / base_sha / <name>_sha（每个插件 feed）/ body_lines

set -euo pipefail

: "${REPO:?missing REPO}"
: "${UPSTREAM_URL:?missing UPSTREAM_URL}"
: "${FW_TAG_PREFIX:?missing FW_TAG_PREFIX}"
: "${BASE_KEY:?missing BASE_KEY}"
: "${EVENT_NAME:=schedule}"

LAST_REL_JSON=""
LAST_BODY=""
REL_READ_FAILED=0

read_last_release() {
  local jq_excl=""
  [ -n "${FW_TAG_EXCLUDE:-}" ] && jq_excl=" | select(.tag_name | startswith(\"${FW_TAG_EXCLUDE}\") | not)"
  LAST_REL_JSON="$(gh api "repos/$REPO/releases?per_page=100" --jq \
    '[ .[] | select(.tag_name | startswith("'"$FW_TAG_PREFIX"'"))'"$jq_excl"' ] | sort_by(.created_at) | reverse | .[0] // empty' 2>/dev/null || true)"
  if [ -z "$LAST_REL_JSON" ]; then
    REL_READ_FAILED=1
    LAST_BODY=""
    return
  fi
  LAST_BODY="$(printf '%s' "$LAST_REL_JSON" | jq -r '.body // ""')"
}

body_get() {
  local label="$1"
  printf '%s' "$LAST_BODY" | grep -oE "${label}:[[:space:]]*[0-9a-zA-Z._-]+" | head -n1 | sed -E "s/^${label}:[[:space:]]*//" || true
}

# probe_head <url> <ref> -> sha (stdout), 3 次重试
probe_head() {
  local url="$1" ref="$2" v=""
  local query
  if [ -z "$ref" ] || [ "$ref" = "HEAD" ]; then
    query="HEAD"
  elif [ ${#ref} -eq 40 ] && [ -z "$(printf %s "$ref" | tr -d '0-9a-f')" ]; then
    # git ls-remote 对纯 40 位 commit 返回空（它只匹配 ref 名），改用 fetch 探测对象是否存在
    for i in 1 2 3; do
      if git fetch --quiet --depth=1 "$url" "$ref" 2>/dev/null; then
        printf %s "$ref"
        return 0
      fi
      sleep 5
    done
    return 1
  else
    query="refs/heads/$ref"
  fi
  local i
  for i in 1 2 3; do
    v="$(git ls-remote "$url" "$query" 2>/dev/null | awk '{print $1}' || true)"
    if [ ${#v} -eq 40 ] && [ -z "$(printf %s "$v" | tr -d '0-9a-f')" ]; then
      printf %s "$v"
      return 0
    fi
    sleep 5
  done
  return 1
}

read_last_release

# ---- 基座上游 ----
SOURCE_MODE=upstream
BASE_SHA=""
if BASE_SHA="$(probe_head "$UPSTREAM_URL" "${UPSTREAM_BRANCH:-}")"; then
  echo "基座上游 ${UPSTREAM_URL}@${UPSTREAM_BRANCH:-HEAD} HEAD: $BASE_SHA"
else
  echo "::warning::基座上游不可达（含删库/网络中断），回退本线上次记录的基座 SHA"
  SOURCE_MODE=mirror
  BASE_SHA="$(body_get "$BASE_KEY")"
  if [ ${#BASE_SHA:-0} -ne 40 ]; then
    echo "上游不可达且没有可回退的基座快照，冻结本轮，保留最后产物。"
    echo "state=frozen" >> "$GITHUB_OUTPUT"
    echo "should_build=false" >> "$GITHUB_OUTPUT"
    echo "source_mode=none" >> "$GITHUB_OUTPUT"
    echo "upstream_sha=" >> "$GITHUB_OUTPUT"
    echo "upstream_short_sha=" >> "$GITHUB_OUTPUT"
    echo "build_date=" >> "$GITHUB_OUTPUT"
    echo "fp=" >> "$GITHUB_OUTPUT"
    exit 0
  fi
  echo "回退基座 SHA: $BASE_SHA"
fi

# ---- 第三方插件 feed ----
declare -A FEED_SHA
declare -a FEED_NAMES
IFS=';' read -ra FEED_ENTRIES <<< "${PLUGIN_FEEDS:-}"
for entry in "${FEED_ENTRIES[@]}"; do
  [ -n "$entry" ] || continue
  name="${entry%%|*}"
  rest="${entry#*|}"
  url="${rest%%|*}"
  ref="${rest#*|}"
  [ "$ref" = "$url" ] && ref=""
  FEED_NAMES+=("$name")
  label="${name}_sha"
  if fs="$(probe_head "$url" "$ref")"; then
    FEED_SHA[$name]="$fs"
    echo "插件 feed $name HEAD: $fs"
  else
    echo "::warning::插件 feed $name 不可达，沿用上次记录"
    last="$(body_get "$label")"
    FEED_SHA[$name]="${last:-unknown}"
  fi
done

# ---- 组合指纹 ----
fp_parts=("base=$BASE_SHA")
for name in "${FEED_NAMES[@]}"; do
  fp_parts+=("${name}=${FEED_SHA[$name]}")
done
# 排序去序，避免顺序影响哈希
fp_input="$(printf '%s\n' "${fp_parts[@]}" | sort)"
FP="$(printf '%s' "$fp_input" | sha256sum | awk '{print substr($1,1,16)}')"

SHORT_SHA="${BASE_SHA:0:8}"
BUILD_DATE="$(date -u +%Y.%m.%d)"

echo "state=active" >> "$GITHUB_OUTPUT"
echo "source_mode=$SOURCE_MODE" >> "$GITHUB_OUTPUT"
echo "upstream_sha=$BASE_SHA" >> "$GITHUB_OUTPUT"
echo "upstream_short_sha=$SHORT_SHA" >> "$GITHUB_OUTPUT"
echo "build_date=$BUILD_DATE" >> "$GITHUB_OUTPUT"
echo "fp=$FP" >> "$GITHUB_OUTPUT"
echo "base_sha=$BASE_SHA" >> "$GITHUB_OUTPUT"
for name in "${FEED_NAMES[@]}"; do
  echo "${name}_sha=${FEED_SHA[$name]}" >> "$GITHUB_OUTPUT"
done

# ---- 与上一轮指纹比对 ----
LAST_FP="$(body_get source_fp)"
echo "上一轮指纹: ${LAST_FP:-none}；本轮指纹: $FP"

if [ "$EVENT_NAME" != "schedule" ]; then
  SHOULD_BUILD="true"
elif [ "$REL_READ_FAILED" = "1" ]; then
  echo "::warning::读取历史 Release 失败，本轮定时运行保守跳过，等待下次巡检。"
  SHOULD_BUILD="false"
elif [ -z "$LAST_FP" ]; then
  SHOULD_BUILD="true"
elif [ "$FP" = "$LAST_FP" ]; then
  SHOULD_BUILD="false"
else
  SHOULD_BUILD="true"
fi
echo "should_build=$SHOULD_BUILD" >> "$GITHUB_OUTPUT"

# 供 Release 正文回写的一行行标签
body_lines="$(printf '%s: %s\n' "$BASE_KEY" "$BASE_SHA")"
for name in "${FEED_NAMES[@]}"; do
  body_lines="$body_lines
$(printf '%s_sha: %s' "$name" "${FEED_SHA[$name]}")"
done
body_lines="$body_lines
source_fp: $FP"
echo "body_lines<<EOF" >> "$GITHUB_OUTPUT"
printf '%s\n' "$body_lines" >> "$GITHUB_OUTPUT"
echo "EOF" >> "$GITHUB_OUTPUT"

if [ "$SHOULD_BUILD" != "true" ]; then
  echo "基座与插件 feed 指纹均未变化，跳过本轮编译。"
  exit 0
fi
