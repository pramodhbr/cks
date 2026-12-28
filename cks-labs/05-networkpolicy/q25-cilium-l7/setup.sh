#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

kubectl get crd ciliumnetworkpolicies.cilium.io >/dev/null
ns np7
kubectl -n np7 run web --image=nginx:1.27 --labels=app=web --expose --port=80
kubectl -n np7 run client --image=curlimages/curl:8.10.1 --labels=role=client -- sleep 1d
echo "Lab Q25 ready. Read question.md"
