#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
set +e
bad=$(cat "$STATE/bad")
begin_check
ok "answer names the pod and deployment" "grep -qE '$bad-[a-z0-9]+-[a-z0-9]+ +$bad\$' /opt/cks/mock4/answer.txt"
for a in billing search gateway reports; do
  want=1; [ "$a" != "$bad" ] || want=0
  ok "$a has $want replica(s)" "[ \"\$(kubectl -n $NS get deploy $a -o jsonpath='{.spec.replicas}')\" = $want ]"
done
finish
