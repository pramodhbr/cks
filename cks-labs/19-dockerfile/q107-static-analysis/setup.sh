#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need kubesec kube-linter
backup /root/df4/pod.yaml; mkdir -p /root/df4
cat > /root/df4/pod.yaml <<'Y'
apiVersion: v1
kind: Pod
metadata: {name: risky}
spec:
  hostPID: true
  containers:
  - name: c
    image: nginx:latest
    securityContext: {privileged: true, runAsUser: 0, capabilities: {add: ["SYS_ADMIN"]}}
Y
echo "Lab Q107 ready. Read question.md"
