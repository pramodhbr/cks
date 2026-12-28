#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns rb4
kubectl -n rb4 create deploy web --image=nginx:1.27
echo "Lab Q64 ready. Read question.md"
