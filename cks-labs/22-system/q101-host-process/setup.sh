#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns hp1
kubectl -n hp1 create deploy metrics --image=busybox:1.36 -- nc -lk -p 5555 -e cat
kubectl -n hp1 patch deploy metrics -p "{\"spec\":{\"template\":{\"spec\":{\"hostNetwork\":true,\"nodeName\":\"$NODE\"}}}}"
echo "Lab Q101 ready. Read question.md"
