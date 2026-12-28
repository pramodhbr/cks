#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need strace crictl jq
ns sy2
kubectl -n sy2 create deploy a --image=busybox:1.36 -- sh -c 'while true; do sleep 2; done'
kubectl -n sy2 create deploy b --image=busybox:1.36 -- sh -c 'while true; do kill -0 1; sleep 2; done'
echo "Lab Q79 ready. Read question.md"
