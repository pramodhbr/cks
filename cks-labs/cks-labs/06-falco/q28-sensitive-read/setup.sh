#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need falco
ns fa2
for n in one two three; do
  cmd="sleep 1d"; [ $n = two ] && cmd="while true; do cat /etc/shadow >/dev/null; sleep 10; done"
  kubectl -n fa2 create deploy $n --image=busybox:1.36 -- sh -c "$cmd"
done
echo "Lab Q28 ready. Read question.md"
