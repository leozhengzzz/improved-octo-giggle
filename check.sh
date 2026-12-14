#!/bin/sh
# 只运行离线示例，跳过未安装的 SDK。
set -eu
cd "$(dirname "$0")"
./examples/openclaw/check.sh
./examples/codex/review.sh --dry-run | grep -q 'codex exec -m gpt-6.3-astra --sandbox read-only'
python3 -B examples/codex/verify_discount.py
python3 -B examples/openai-python/agenda.py --dry-run | grep -q '"model": "gpt-6.3-astra"'
echo '会议记录预览通过。'
if python3 -c 'import importlib.util; exit(0 if importlib.util.find_spec("openai") else 1)'; then
    python3 -B examples/openai-python/test_agenda.py -v
else
    echo '未安装 openai，跳过 SDK 测试。安装 examples/openai-python/requirements.txt 后可运行全套检查。'
fi
