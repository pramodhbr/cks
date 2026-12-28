#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need strace crictl jq
ns sy1; backup /root/syscalls.txt
kubectl -n sy1 apply -f - <<Y
apiVersion: v1
kind: Pod
metadata: {name: worker}
spec:
  nodeName: $NODE
  containers:
  - {name: c, image: "busybox:1.36", command: ["sh","-c","while true; do ls / >/dev/null; sleep 1; done"]}
Y
echo "Lab Q78 ready. Read question.md"
