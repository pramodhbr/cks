#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need apparmor_parser
ns aa2
F=/etc/apparmor.d/k8s-lab-nowrite; backup $F
printf 'profile k8s-lab-nowrite flags=(attach_disconnected) {\n  file,\n  deny /etc/** w,\n}\n' > $F
apparmor_parser -r $F
kubectl -n aa2 apply -f - <<Y
apiVersion: v1
kind: Pod
metadata: {name: guard}
spec:
  nodeName: $NODE
  containers:
  - name: c
    image: busybox:1.36
    command: ["sleep","1d"]
    securityContext: {appArmorProfile: {type: Localhost, localhostProfile: lab-nowrite}}
Y
echo "Lab Q17 ready. Read question.md"
