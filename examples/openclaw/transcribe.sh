#!/bin/bash
set -eu

preview=false
if [[ ${1:-} == --dry-run ]]; then
  preview=true
  shift
fi
if [[ $# != 1 || -z ${1:-} ]]; then
  echo '用法：./transcribe.sh [--dry-run] 音频文件' >&2
  exit 2
fi

file=$1
shopt -s nocasematch
case "$file" in
  *.wav|*.mp3|*.m4a|*.ogg|*.webm) ;;
  *) echo '请选择 WAV、MP3、M4A、OGG 或音频 WebM 文件。' >&2; exit 2 ;;
esac
[[ $file == /* ]] || file="$PWD/$file"
model=openai/gpt-6.3-astra

if [[ $preview == true ]]; then
  quote="'\\''"
  printf "openclaw infer audio transcribe --file '%s' --model %s\n" "${file//\'/$quote}" "$model"
  exit 0
fi
if [[ ! -f $file || ! -r $file || ! -s $file ]]; then
  echo '请确认录音文件存在、可读且非空。' >&2
  exit 2
fi
if ! command -v openclaw >/dev/null; then
  echo '未找到 openclaw，请按 README.md 安装。' >&2
  exit 127
fi
exec openclaw infer audio transcribe --file "$file" --model "$model"
