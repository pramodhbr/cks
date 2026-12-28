#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
begin_check
ok "Falco is running" "systemctl is-active -q $UNIT"
ok "default rules file unchanged" "sha256sum -c $STATE/sum"
ok "override block used" "grep -rq 'override:' $RULES_D/lab-mock.yaml"
ok "priority and field order" "has 'Critical [0-9:.]+,root,cat,[0-9a-f]{12}( |\$)'"
finish
