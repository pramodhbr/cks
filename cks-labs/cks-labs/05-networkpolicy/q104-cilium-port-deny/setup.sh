#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

kubectl get crd ciliumnetworkpolicies.cilium.io >/dev/null
ns np9
kubectl -n np9 run scraper --image=busybox:1.36 --labels=app=scraper -- sleep 1d
echo "Lab Q104 ready. Read question.md"
