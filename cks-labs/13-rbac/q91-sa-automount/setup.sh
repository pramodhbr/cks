#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns rb7
kubectl -n rb7 create deploy web --image=nginx:1.27
echo "Lab Q91 ready. Read question.md"
