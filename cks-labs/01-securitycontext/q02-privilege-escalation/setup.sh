#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns sc2
kubectl -n sc2 apply -f - <<'Y'
apiVersion: apps/v1
kind: Deployment
metadata: {name: api}
spec:
  selector: {matchLabels: {app: api}}
  template:
    metadata: {labels: {app: api}}
    spec:
      containers:
      - {name: main, image: "busybox:1.36", command: ["sleep","1d"]}
      - {name: sidecar, image: "busybox:1.36", command: ["sleep","1d"]}
Y
echo "Lab Q2 ready. Read question.md"
