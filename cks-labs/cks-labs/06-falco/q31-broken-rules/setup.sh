#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need falco
F=/etc/falco/falco_rules.local.yaml; backup $F
cat >> $F <<'R'

- rule: Lab broken rule
  desc: broken on purpose
  condition: spawned_process and proc.nam = nc
  output: "nc run %proc.cmdline"
  priority: WARNING
R
systemctl restart 'falco*' || true
echo "Lab Q31 ready. Read question.md"
