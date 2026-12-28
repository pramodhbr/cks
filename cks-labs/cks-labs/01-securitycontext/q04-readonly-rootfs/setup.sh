#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns sc4
kubectl -n sc4 apply -f - <<'Y'
apiVersion: v1
kind: Pod
metadata: {name: logger}
spec:
  containers:
  - name: c
    image: busybox:1.36
    command: ["sh","-c","while true; do date >> /var/log/app/out.log || exit 1; sleep 5; done"]
    securityContext: {readOnlyRootFilesystem: true}
Y
echo "Lab Q4 ready. Read question.md"
