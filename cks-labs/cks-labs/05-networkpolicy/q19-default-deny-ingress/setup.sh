#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns np1
kubectl -n np1 run web --image=nginx:1.27 --labels=app=web --expose --port=80
echo "Lab Q19 ready. Read question.md"
