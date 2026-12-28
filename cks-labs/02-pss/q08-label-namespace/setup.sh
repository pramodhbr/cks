#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns pss2
kubectl -n pss2 run good --image=nginx:1.27
kubectl -n pss2 run bad --image=nginx:1.27 --privileged
echo "Lab Q8 ready. Read question.md"
