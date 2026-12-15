#!/bin/sh
set -eu

# Read the Pages API response from stdin. Only a known source may allow deployment.
case "$1" in
  200)
    if ! jq -ers '
      if length != 1 then empty
      elif .[0].build_type == "workflow" then "true"
      elif .[0].build_type == "legacy" then "false"
      else empty end
    '; then
      printf '%s\n' '::error::Pages 설정 응답이 잘못됐거나 build_type을 확인할 수 없습니다.' >&2
      exit 1
    fi
    ;;
  404) printf 'false\n' ;;
  *)
    printf '::error::Pages 설정 조회에 실패했습니다 (HTTP %s).\n' "$1" >&2
    exit 1
    ;;
esac
