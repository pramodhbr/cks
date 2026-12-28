#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need jq
backup /root/sample-audit.log; backup /root/culprit.txt
for u in "alice get" "bob list" "system:serviceaccount:ci:deployer delete"; do
  set -- $u
  echo "{\"kind\":\"Event\",\"user\":{\"username\":\"$1\"},\"verb\":\"$2\",\"objectRef\":{\"resource\":\"secrets\",\"name\":\"db-pass\",\"namespace\":\"prod\"}}"
done > /root/sample-audit.log
echo "Lab Q48 ready. Read question.md"
