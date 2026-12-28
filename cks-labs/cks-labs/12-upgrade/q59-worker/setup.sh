#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

kubectl get nodes -o wide
echo "Lab Q59 ready. Read question.md"
