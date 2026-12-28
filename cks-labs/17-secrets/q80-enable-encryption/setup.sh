#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns en1
kubectl -n en1 create secret generic old --from-literal=pw=plain123
backup $APISERVER; backup /etc/kubernetes/enc/enc.yaml
echo "Lab Q80 ready. Read question.md"
