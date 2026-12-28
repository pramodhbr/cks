#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
begin_check
ok "Falco is running" "systemctl is-active -q $UNIT"
ok "Mock cat rule still present" "grep -rq 'rule: Mock cat' $RULES_D"
ok "alert for pod t" "has 'MOCK-CAT pod=t( |\$)'"
finish
