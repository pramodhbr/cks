#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need syft
ns sb3
i=1; for v in 3.19 3.16 3.20; do kubectl -n sb3 run app$i --image=alpine:$v -- sleep 1d; i=$((i+1)); done
echo "Lab Q56 ready. Read question.md"
