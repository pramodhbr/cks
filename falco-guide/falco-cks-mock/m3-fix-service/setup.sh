#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
mock_init
pod t $NS nginx:1.27 'while true; do cat /etc/hostname >/dev/null; sleep 4; done' false
f=$RULES_D/lab-mock.yaml
cat > $f << 'R'
- rule: Mock cat
  desc: cat in a container
  condition: spawned_process and container and proc.name=cat
  output: "MOCK-CAT pod=%k8s.pod.name"
  priority: WARNING
R
case $((RANDOM % 3)) in
  0) sed -i 's/^  desc:/   desc:/' $f ;;
  1) sed -i 's/and container and/and in_a_pod and/' $f ;;
  2) sed -i 's/k8s\.pod\.name/k8s.podname/' $f ;;
esac
restart_falco >/dev/null
start_timer
