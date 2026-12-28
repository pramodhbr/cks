#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns en3
kubectl -n en3 create secret generic creds --from-literal=password=lab123
kubectl -n en3 apply -f - <<'Y'
apiVersion: v1
kind: Pod
metadata: {name: app}
spec:
  containers:
  - name: c
    image: busybox:1.36
    command: ["sleep","1d"]
    env: [{name: PASSWORD, valueFrom: {secretKeyRef: {name: creds, key: password}}}]
Y
echo "Lab Q82 ready. Read question.md"
