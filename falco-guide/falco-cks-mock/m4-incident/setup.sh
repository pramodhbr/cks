#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
mock_init
rm -rf /opt/cks/mock4; mkdir -p /opt/cks/mock4
apps=(billing search gateway reports)
bad=${apps[$((RANDOM % 4))]}
echo "$bad" > "$STATE/bad"
for a in "${apps[@]}"; do
  f=/etc/hostname; [ "$a" != "$bad" ] || f=/etc/shadow
  deploy $a $NS nginx:1.27 "while true; do cat $f >/dev/null; sleep 4; done" false
done
start_timer
