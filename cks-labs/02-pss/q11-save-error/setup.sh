#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns pss5
kubectl label ns pss5 pod-security.kubernetes.io/enforce=restricted --overwrite
kubectl -n pss5 apply -f - <<'Y'
apiVersion: apps/v1
kind: Deployment
metadata: {name: multi}
spec:
  selector: {matchLabels: {app: multi}}
  template:
    metadata: {labels: {app: multi}}
    spec:
      securityContext: {runAsUser: 1000, runAsNonRoot: true}
      initContainers:
      - {name: init, image: "busybox:1.36", command: ["true"]}
      containers:
      - {name: c, image: "busybox:1.36", command: ["sleep","1d"]}
Y
echo "Lab Q11 ready. Read question.md"
