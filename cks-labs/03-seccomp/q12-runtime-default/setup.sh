#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns sec1
kubectl -n sec1 create deploy web --image=nginx:1.27
echo "Lab Q12 ready. Read question.md"
