#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns rb9
kubectl -n rb9 create sa old-ci
kubectl -n rb9 create secret generic app-config --from-literal=a=b
kubectl -n rb9 apply -f - <<'Y'
apiVersion: v1
kind: Secret
metadata:
  name: ci-token
  annotations: {kubernetes.io/service-account.name: old-ci}
type: kubernetes.io/service-account-token
Y
echo "Lab Q115 ready. Read question.md"
