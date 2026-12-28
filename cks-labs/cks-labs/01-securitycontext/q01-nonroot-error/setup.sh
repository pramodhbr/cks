#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns sc1
kubectl -n sc1 apply -f - <<'Y'
apiVersion: apps/v1
kind: Deployment
metadata: {name: web}
spec:
  replicas: 1
  selector: {matchLabels: {app: web}}
  template:
    metadata: {labels: {app: web}}
    spec:
      securityContext: {runAsNonRoot: true}
      containers:
      - {name: c, image: "busybox:1.36", command: ["sleep","1d"]}
Y
echo "Lab Q1 ready. Read question.md"
