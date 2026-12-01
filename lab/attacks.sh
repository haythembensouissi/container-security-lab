#!/usr/bin/env bash
set -u
cd "$(dirname "$0")"
LABELS=../data/labels.csv
[ -f "$LABELS" ] || echo "run_id,scenario,start,end" > "$LABELS"
RUN=$(date +%s)
docker compose down -v >/dev/null 2>&1
docker compose up -d >/dev/null 2>&1
sleep 5
run() { id=$1; shift; s=$(date +%s.%N); "$@" >/dev/null 2>&1; e=$(date +%s.%N); echo "$RUN,$id,$s,$e" >> "$LABELS"; sleep 2; }
run S1 docker exec web-root sh -c 'id; hostname'
run S2 docker exec web-root cat /etc/shadow
run S3 docker exec sockbox sh -c 'apk add -q docker-cli && docker ps'
run S4 docker exec attacker sh -c 'apk add -q nmap && nmap -sT -p 1-1000 web-root db'
run S5 docker exec attacker sh -c 'apk add -q curl'
run S6 docker exec privbox sh -c 'touch /usr/bin/fake-tool'