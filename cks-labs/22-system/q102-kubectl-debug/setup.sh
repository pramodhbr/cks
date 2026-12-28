#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns dbg1
kubectl -n dbg1 apply -f - <<'Y'
apiVersion: v1
kind: Pod
metadata: {name: quiet}
spec:
  containers: [{name: app, image: "registry.k8s.io/pause:3.10"}]
Y
echo "Lab Q102 ready. Read question.md"
