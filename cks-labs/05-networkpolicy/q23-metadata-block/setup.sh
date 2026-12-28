#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns np5
kubectl -n np5 run app --image=busybox:1.36 -- sleep 1d
echo "Lab Q23 ready. Read question.md"
