#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need falco
ns fa1
kubectl -n fa1 run target --image=nginx:1.27
echo "Lab Q27 ready. Read question.md"
