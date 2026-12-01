#!/usr/bin/env bash
cd "$(dirname "$0")"
N=${1:-200}
for i in $(seq "$N"); do
  docker exec attacker wget -qO- http://web-root >/dev/null 2>&1
  docker exec db mysqladmin ping -uroot -proot123 >/dev/null 2>&1
  docker exec web-root ls /usr/share/nginx/html >/dev/null 2>&1
  sleep $((RANDOM % 3 + 1))
done