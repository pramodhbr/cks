#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
begin_check
ok "Falco is running" "systemctl is-active -q $UNIT"
ok "process rule alerts for worker" "has 'MOCK-PROC.*worker'"
ok "file rule alerts for writer" "has 'MOCK-FILE.*writer'"
ok "network rule alerts for web" "has 'MOCK-NET.*web'"
finish
