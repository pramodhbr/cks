#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need istioctl
ns is5
kubectl label ns is5 istio-injection=enabled --overwrite
kubectl -n is5 run web --image=nginx:1.27 --labels=app=web --expose --port=80
kubectl -n is5 run client --image=curlimages/curl:8.10.1 -- sleep 1d
kubectl -n is5 apply -f - <<'Y'
apiVersion: security.istio.io/v1
kind: AuthorizationPolicy
metadata: {name: allow-all}
spec: {action: ALLOW, rules: [{}]}
Y
echo "Lab Q44 ready. Read question.md"
