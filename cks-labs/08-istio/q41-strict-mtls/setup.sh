#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need istioctl
ns is2; ns is2-out
kubectl label ns is2 istio-injection=enabled --overwrite
kubectl -n is2 run web --image=nginx:1.27 --labels=app=web --expose --port=80
kubectl -n is2-out run client --image=curlimages/curl:8.10.1 -- sleep 1d
echo "Lab Q41 ready. Read question.md"
