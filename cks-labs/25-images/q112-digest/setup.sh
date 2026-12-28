#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns im4
kubectl -n im4 create deploy web --image=nginx:1.27
echo "Lab Q112 ready. Read question.md"
