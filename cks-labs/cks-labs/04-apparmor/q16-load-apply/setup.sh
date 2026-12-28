#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need apparmor_parser
ns aa1; backup /root/deny-write; backup /root/aa1.yaml
cat > /root/deny-write <<'P'
#include <tunables/global>
profile k8s-deny-write flags=(attach_disconnected) {
  #include <abstractions/base>
  file,
  deny /** w,
}
P
cat > /root/aa1.yaml <<Y
apiVersion: v1
kind: Pod
metadata: {name: guard, namespace: aa1}
spec:
  nodeName: $NODE
  containers:
  - {name: c, image: "busybox:1.36", command: ["sleep","1d"]}
Y
echo "Lab Q16 ready. Read question.md"
