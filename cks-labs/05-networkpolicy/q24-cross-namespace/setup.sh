#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns np6-data; ns np6-app; ns np6-other
kubectl -n np6-data run store --image=nginx:1.27 --expose --port=80
echo "Lab Q24 ready. Read question.md"
