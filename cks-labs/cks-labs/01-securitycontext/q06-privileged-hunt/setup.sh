#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns sc6
for n in alpha beta gamma delta; do kubectl -n sc6 create deploy $n --image=nginx:1.27 >/dev/null; done
kubectl -n sc6 patch deploy beta --type=json -p '[{"op":"add","path":"/spec/template/spec/containers/0/securityContext","value":{"privileged":true}}]'
kubectl -n sc6 patch deploy delta -p '{"spec":{"template":{"spec":{"hostPID":true}}}}'
echo "Lab Q6 ready. Read question.md"
