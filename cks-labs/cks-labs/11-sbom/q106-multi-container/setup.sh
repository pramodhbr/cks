#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need bom
ns sb6; backup /root/catalog.spdx
kubectl -n sb6 apply -f - <<'Y'
apiVersion: apps/v1
kind: Deployment
metadata: {name: catalog}
spec:
  selector: {matchLabels: {app: catalog}}
  template:
    metadata: {labels: {app: catalog}}
    spec:
      containers:
      - {name: web, image: "alpine:3.20", command: ["sleep","1d"]}
      - {name: cache, image: "alpine:3.16", command: ["sleep","1d"]}
      - {name: worker, image: "alpine:3.19", command: ["sleep","1d"]}
Y
echo "Lab Q106 ready. Read question.md"
