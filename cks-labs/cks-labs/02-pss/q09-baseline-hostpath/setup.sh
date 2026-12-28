#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns pss3
kubectl label ns pss3 pod-security.kubernetes.io/enforce=baseline --overwrite
backup /root/pss3.yaml
cat > /root/pss3.yaml <<'Y'
apiVersion: v1
kind: Pod
metadata: {name: store, namespace: pss3}
spec:
  hostNetwork: true
  containers:
  - name: c
    image: busybox:1.36
    command: ["sleep","1d"]
    volumeMounts: [{name: d, mountPath: /data}]
  volumes: [{name: d, hostPath: {path: /tmp}}]
Y
echo "Lab Q9 ready. Read question.md"
