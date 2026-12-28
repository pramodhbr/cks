#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need falco
ns fa6; backup /etc/falco/falco_rules.local.yaml
kubectl -n fa6 create deploy quiet --image=busybox:1.36 -- sleep 1d
kubectl -n fa6 create deploy probe --image=busybox:1.36 -- sh -c 'while true; do head -c1 /dev/mem; sleep 5; done'
kubectl -n fa6 patch deploy probe --type=json -p '[{"op":"add","path":"/spec/template/spec/containers/0/securityContext","value":{"privileged":true}}]'
echo "Lab Q32 ready. Read question.md"
