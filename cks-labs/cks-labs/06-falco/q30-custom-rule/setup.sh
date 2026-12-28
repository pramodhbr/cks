#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need falco
ns fa4; backup /etc/falco/falco_rules.local.yaml
kubectl -n fa4 run pkg --image=alpine:3.20 -- sh -c "while true; do apk --version; sleep 5; done"
echo "Lab Q30 ready. Read question.md"
