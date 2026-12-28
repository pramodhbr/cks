#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need istioctl
ns is1
kubectl -n is1 create deploy web --image=nginx:1.27
echo "Lab Q40 ready. Read question.md"
