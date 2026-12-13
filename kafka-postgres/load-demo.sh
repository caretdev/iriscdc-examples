#!/bin/sh
# Loads the Demo.Data class into the mirrored DEMO database on the primary and adds rows.
# usage: ./load-demo.sh [rows]     (default 5)
set -e
cd "$(dirname "$0")"
rows=${1:-5}
primary=
for i in $(seq 1 60); do
  for d in data-a data-b; do
    p=$(echo 'write $SYSTEM.Mirror.IsPrimary(),!' | docker compose exec -T $d iris session IRIS -U %SYS 2>/dev/null | grep -E '^[01]$' || true)
    [ "$p" = 1 ] && primary=$d
  done
  [ -n "$primary" ] && break
  sleep 5
done
[ -n "$primary" ] || { echo "no mirror primary yet, try again in a minute" >&2; exit 1; }
echo "primary: $primary"
docker compose cp src/Demo/Data.cls "$primary":/tmp/Data.cls
printf 'do $system.OBJ.Load("/tmp/Data.cls","ck")\ndo ##class(Demo.Data).Populate(%s)\nwrite "Demo.Data rows: ",##class(Demo.Data).%%ExistsId(1)\nhalt\n' "$rows" |
  docker compose exec -T "$primary" iris session IRIS -U DEMO
