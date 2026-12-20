#!/usr/bin/env bash
set -euo pipefail

usage() {
  printf '%s\n' \
    '用法：./service.sh <操作> <Compose服务名>' \
    '操作：start | stop | down | restart | status | logs' \
    '列出服务：./service.sh list'
}

if [[ $# -eq 0 || ( $# -eq 1 && "$1" == --help ) ]]; then
  usage
  exit 0
fi

if [[ $# -eq 1 && "$1" == list ]]; then
  set -- config --services
elif [[ $# -eq 2 && -n "$2" ]]; then
  service=$2
  case "$1" in
    start) set -- up -d -- "$service" ;;
    stop) set -- stop -- "$service" ;;
    down) set -- down -- "$service" ;;
    restart) set -- restart -- "$service" ;;
    status) set -- ps -a -- "$service" ;;
    logs) set -- logs --tail 100 -f -- "$service" ;;
    *) usage >&2; exit 1 ;;
  esac
else
  usage >&2
  exit 1
fi

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
exec docker compose -f docker-compose.yaml "$@"
