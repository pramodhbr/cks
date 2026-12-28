#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need istioctl
ns is4
kubectl label ns is4 istio-injection=enabled --overwrite
kubectl -n is4 create sa frontend
kubectl -n is4 run web --image=nginx:1.27 --labels=app=web --expose --port=80
kubectl -n is4 run good --image=curlimages/curl:8.10.1 --overrides='{"spec":{"serviceAccountName":"frontend"}}' -- sleep 1d
kubectl -n is4 run bad --image=curlimages/curl:8.10.1 -- sleep 1d
echo "Lab Q43 ready. Read question.md"
