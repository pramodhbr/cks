#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns np4
kubectl -n np4 run back --image=nginx:1.27 --labels=app=back --expose --port=80
kubectl -n np4 run front --image=busybox:1.36 --labels=app=front -- sleep 1d
kubectl -n np4 apply -f - <<'Y'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: default-deny}
spec: {podSelector: {}, policyTypes: [Ingress, Egress]}
---
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: front-out}
spec:
  podSelector: {matchLabels: {app: front}}
  policyTypes: [Egress]
  egress:
  - to: [{podSelector: {matchLabels: {app: back}}}]
    ports: [{port: 80}]
---
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: back-in}
spec:
  podSelector: {matchLabels: {app: back}}
  policyTypes: [Ingress]
  ingress:
  - from: [{podSelector: {matchLabels: {app: frontend}}}]
    ports: [{port: 8080}]
Y
echo "Lab Q22 ready. Read question.md"
