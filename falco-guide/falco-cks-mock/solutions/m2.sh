#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
cat > $RULES_D/lab-mock.yaml << 'R'
- rule: Read sensitive file untrusted
  output: "%evt.time,%user.name,%proc.name,%container.id"
  priority: CRITICAL
  override:
    output: replace
    priority: replace
R
validate; restart_falco
