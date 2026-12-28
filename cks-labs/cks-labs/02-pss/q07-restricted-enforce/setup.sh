#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns pss1
kubectl label ns pss1 pod-security.kubernetes.io/enforce=restricted --overwrite
kubectl -n pss1 create deploy app --image=busybox:1.36 -- sleep 1d
echo "Lab Q7 ready. Read question.md"
