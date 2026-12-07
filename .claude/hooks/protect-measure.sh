#!/usr/bin/env bash
# PreToolUse 훅: Edit · Write 로 productivity.csv 를 고치려 하면 차단한다.
# 측정표에는 /measure 스킬(Bash 로 끝에 1행 추가)만 쓴다.

input=$(cat)

# 도구 입력 JSON 에서 file_path 값을 꺼낸다 (jq 없이 동작).
file_path=$(printf '%s' "$input" | sed -n 's/.*"file_path"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -n 1)

case "$file_path" in
  productivity.csv | */productivity.csv | *\\productivity.csv)
    echo "측정표는 /measure 로 1행만 추가" >&2
    exit 2
    ;;
esac

exit 0
