#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
mock_init
sha256sum /etc/falco/falco_rules.yaml > "$STATE/sum"
pod reader $NS nginx:1.27 'while true; do cat /etc/shadow >/dev/null; sleep 4; done' false
start_timer
