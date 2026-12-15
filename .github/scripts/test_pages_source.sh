#!/bin/sh
set -eu

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
resolver="$script_dir/pages_source.sh"
checks=0

check_response() {
  status=$1
  body=$2
  expected=$3
  if actual=$(printf '%s' "$body" | sh "$resolver" "$status" 2>&1); then
    result=$actual
  else
    case "$actual" in
      *'::error::'*) result=error ;;
      *) result=missing_error_message ;;
    esac
  fi
  if [ "$result" != "$expected" ]; then
    printf 'Pages 설정 검사 실패 (HTTP %s, %s) 기대값 %s, 실제 출력 %s\n' \
      "$status" "$body" "$expected" "$actual" >&2
    exit 1
  fi
  checks=$((checks + 1))
}

check_response 200 '{"build_type":"workflow"}' true
check_response 200 '{"build_type":"legacy"}' false
check_response 404 '{"message":"Not Found"}' false
for status in 301 401 403 429 500; do
  check_response "$status" '{"build_type":"workflow"}' error
done
for invalid in '' '{' '{}' 'null' '{"build_type":false}' '{"build_type":"other"}' \
  '{"build_type":"workflow\n"}' '{"build_type":"workflow"} {}'; do
  check_response 200 "$invalid" error
done

printf 'Pages 설정 검사 %s개 통과\n' "$checks"
