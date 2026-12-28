#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need falco
ns fa7; kubectl -n fa7 run target --image=nginx:1.27
backup /etc/falco/falco.yaml; backup /etc/falco/falco_rules.local.yaml
echo "Lab Q108 ready. Read question.md"
