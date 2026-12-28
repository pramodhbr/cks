#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns np3
kubectl -n np3 run db --image=nginx:1.27 --labels=app=db
kubectl -n np3 apply -f - <<'Y'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: db-allow}
spec:
  podSelector: {matchLabels: {app: db}}
  policyTypes: [Ingress]
  ingress:
  - from:
    - namespaceSelector: {matchLabels: {team: shop}}
    - podSelector: {matchLabels: {role: api}}
Y
echo "Lab Q21 ready. Read question.md"
