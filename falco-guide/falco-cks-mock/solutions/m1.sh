#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
cat > $RULES_D/lab-mock.yaml << 'R'
- rule: Mock process
  desc: id started in a container
  condition: spawned_process and container and proc.name=id
  output: "MOCK-PROC pod=%k8s.pod.name cmd=%proc.cmdline"
  priority: WARNING
- rule: Mock file
  desc: write under etc
  condition: open_write and container and fd.name startswith /etc/
  output: "MOCK-FILE pod=%k8s.pod.name file=%fd.name"
  priority: WARNING
- rule: Mock net
  desc: outbound from web
  condition: outbound and container and k8s.pod.name=web
  output: "MOCK-NET pod=%k8s.pod.name conn=%fd.name"
  priority: WARNING
R
validate; restart_falco
