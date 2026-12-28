#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns im2
kubectl -n im2 create deploy web --image=nginx:1.27
echo "Lab Q89 ready. Read question.md"
