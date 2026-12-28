#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns cs3
kubectl -n cs3 create sa approver
echo "Lab Q52 ready. Read question.md"
