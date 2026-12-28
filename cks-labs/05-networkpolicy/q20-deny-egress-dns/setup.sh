#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns np2
kubectl -n np2 run client --image=busybox:1.36 -- sleep 1d
echo "Lab Q20 ready. Read question.md"
