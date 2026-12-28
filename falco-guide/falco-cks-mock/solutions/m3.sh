#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
f=$RULES_D/lab-mock.yaml
journalctl -u $UNIT -n 20 --no-pager || true
sed -i 's/^   desc:/  desc:/; s/in_a_pod/container/; s/k8s\.podname/k8s.pod.name/' $f
validate; restart_falco
