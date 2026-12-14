#!/bin/sh
set -eu

if [ "$#" -gt 1 ] || { [ "$#" -eq 1 ] && [ "$1" != "--dry-run" ]; }; then
    echo '用法：review.sh [--dry-run]' >&2
    exit 2
fi
mode=${1:-live}
if [ -L "$0" ]; then
    echo '请直接运行示例目录中的 review.sh。' >&2
    exit 1
fi
CDPATH= cd -P "$(dirname "$0")"
if [ ! -f discount.py ] || [ -L discount.py ]; then
    echo '请恢复本示例自带的普通文件 discount.py。' >&2
    exit 1
fi

prompt="请用中文只读评审下方的 discount.py，以文件中的收银规则为准。
给出一个能复现问题的订单金额、实际和预期应付金额、最小修复以及覆盖边界的回归用例。
仅分析给出的代码，不要调用工具、读取其他文件或执行修改。

$(cat discount.py)"
set -- codex exec -m gpt-6.3-astra --sandbox read-only --ignore-user-config --ephemeral --skip-git-repo-check -

if [ "$mode" = "--dry-run" ]; then
    printf '%s\n\n%s\n' "$*" "$prompt"
    exit 0
fi
if ! command -v codex >/dev/null 2>&1; then
    echo '未找到 Codex CLI。请按 README 安装并登录，或使用 --dry-run。' >&2
    exit 127
fi

# 从空目录启动，避免把仓库中的其他文件和参考答案作为项目上下文。
workdir=$(mktemp -d "${TMPDIR:-/tmp}/codex-discount.XXXXXXXX")
trap 'rmdir "$workdir"' EXIT
printf '%s\n' "$prompt" | (cd "$workdir" && "$@")
