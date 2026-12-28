#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
mock_init
pod worker $NS nginx:1.27 'while true; do id >/dev/null; sleep 4; done' false
pod writer $NS nginx:1.27 'while true; do echo x >> /etc/mock.conf; sleep 4; done' false
pod web $NS nginx:1.27 'while true; do timeout 2 bash -c "echo > /dev/tcp/kubernetes.default.svc/443"; sleep 4; done' false
start_timer
