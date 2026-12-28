#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need bom trivy
ns sb5; backup /root/worst.spdx.json
for v in 1.19 1.21 1.27; do kubectl -n sb5 create deploy "web-${v/./-}" --image=nginx:$v; done
echo "Lab Q90 ready. Read question.md"
