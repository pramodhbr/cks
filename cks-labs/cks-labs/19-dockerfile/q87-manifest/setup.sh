#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

backup /root/df3/deploy.yaml; mkdir -p /root/df3
cat > /root/df3/deploy.yaml <<'Y'
apiVersion: apps/v1
kind: Deployment
metadata: {name: db}
spec:
  selector: {matchLabels: {app: db}}
  template:
    metadata: {labels: {app: db}}
    spec:
      containers:
      - name: c
        image: busybox:1.36
        command: ["sleep","1d"]
        securityContext: {privileged: true, runAsUser: 0, readOnlyRootFilesystem: true}
Y
echo "Lab Q87 ready. Read question.md"
