#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns cs1
for f in jane.key jane.csr jane.crt; do backup /root/$f; done
kubectl delete csr jane --ignore-not-found
echo "Lab Q50 ready. Read question.md"
