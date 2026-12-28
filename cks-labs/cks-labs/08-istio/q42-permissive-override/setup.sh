#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need istioctl
ns is3; ns is3-out
kubectl label ns is3 istio-injection=enabled --overwrite
kubectl -n is3 run web --image=nginx:1.27 --labels=app=web --expose --port=80
kubectl -n is3-out run client --image=curlimages/curl:8.10.1 -- sleep 1d
kubectl -n is3 apply -f - <<'Y'
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata: {name: default}
spec: {mtls: {mode: STRICT}}
---
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata: {name: web-legacy}
spec:
  selector: {matchLabels: {app: web}}
  mtls: {mode: PERMISSIVE}
Y
echo "Lab Q42 ready. Read question.md"
