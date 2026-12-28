#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need falco
backup /etc/falco/falco_rules.local.yaml
echo "Lab Q109 ready. Read question.md"
