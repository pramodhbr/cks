#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns sc5
kubectl -n sc5 apply -f - <<'Y'
apiVersion: v1
kind: Pod
metadata: {name: ids}
spec:
  securityContext: {runAsUser: 1000, runAsGroup: 3000, fsGroup: 2000}
  containers:
  - name: c
    image: busybox:1.36
    command: ["sleep","1d"]
    securityContext: {runAsUser: 0}
Y
echo "Lab Q5 ready. Read question.md"
