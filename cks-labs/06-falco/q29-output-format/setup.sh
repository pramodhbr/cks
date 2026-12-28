#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need falco
ns fa3
kubectl -n fa3 run target --image=nginx:1.27
backup /etc/falco/falco_rules.local.yaml
echo "Lab Q29 ready. Read question.md"
