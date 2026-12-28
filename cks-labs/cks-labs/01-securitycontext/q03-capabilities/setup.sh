#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns sc3
kubectl -n sc3 apply -f - <<'Y'
apiVersion: v1
kind: Pod
metadata: {name: net}
spec:
  containers:
  - name: c
    image: busybox:1.36
    command: ["sleep","1d"]
    securityContext: {capabilities: {add: ["SYS_ADMIN","NET_ADMIN"]}}
Y
echo "Lab Q3 ready. Read question.md"
