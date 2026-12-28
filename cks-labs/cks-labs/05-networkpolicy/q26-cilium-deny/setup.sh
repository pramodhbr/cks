#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

kubectl get crd ciliumnetworkpolicies.cilium.io >/dev/null
ns np8
kubectl -n np8 run web --image=nginx:1.27 --labels=app=web --expose --port=80
kubectl -n np8 run bad --image=busybox:1.36 --labels=role=untrusted -- sleep 1d
kubectl -n np8 apply -f - <<'Y'
apiVersion: cilium.io/v2
kind: CiliumNetworkPolicy
metadata: {name: allow-all-web}
spec:
  endpointSelector: {matchLabels: {app: web}}
  ingress: [{fromEntities: [cluster]}]
Y
echo "Lab Q26 ready. Read question.md"
