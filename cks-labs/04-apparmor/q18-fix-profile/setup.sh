#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need apparmor_parser
ns aa3
F=/etc/apparmor.d/k8s-lab-writer; backup $F
printf 'profile k8s-lab-writer flags=(attach_disconnected) {\n  file,\n  deny /** w,\n}\n' > $F
apparmor_parser -r $F
kubectl -n aa3 apply -f - <<Y
apiVersion: v1
kind: Pod
metadata: {name: writer}
spec:
  nodeName: $NODE
  containers:
  - name: c
    image: busybox:1.36
    command: ["sleep","1d"]
    securityContext: {appArmorProfile: {type: Localhost, localhostProfile: k8s-lab-writer}}
Y
echo "Lab Q18 ready. Read question.md"
