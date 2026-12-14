#!/bin/bash
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
clip="$tmp/周会 01.m4a"
printf 'offline fixture' > "$clip"

cat > "$tmp/openclaw" <<'MOCK'
#!/bin/bash
set -eu
[[ $# == 7 && $1 == infer && $2 == audio && $3 == transcribe &&
   $4 == --file && $5 == "$CLIP" && $6 == --model && $7 == openai/gpt-6.3-astra ]]
echo "mock-ok"
MOCK
chmod +x "$tmp/openclaw"

# 只允许找到本地替身，即便机器已安装 OpenClaw 也不会调用它。
run() {
  PATH="$tmp" CLIP="$clip" OPENAI_API_KEY=offline-test ./transcribe.sh "$@"
}
preview=$(run --dry-run "$clip" 2>&1)
[[ $preview == "openclaw infer audio transcribe --file '$clip' --model openai/gpt-6.3-astra" &&
   $preview != *offline-test* ]]
[[ $(run "$clip" 2>&1) == mock-ok ]]
if run sample.txt 2>/dev/null || run "$tmp/missing.wav" 2>/dev/null; then
  echo '错误输入未被拒绝。' >&2
  exit 1
fi
echo 'OpenClaw 离线校验通过。'
