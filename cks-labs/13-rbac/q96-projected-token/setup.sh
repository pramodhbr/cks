#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns rb8
kubectl -n rb8 create sa pay
kubectl -n rb8 create deploy pay --image=nginx:1.27
kubectl -n rb8 set sa deploy/pay pay
kubectl -n rb8 patch deploy pay --type=json -p '[{"op":"replace","path":"/spec/template/spec/containers/0/name","value":"c"}]'
echo "Lab Q96 ready. Read question.md"
