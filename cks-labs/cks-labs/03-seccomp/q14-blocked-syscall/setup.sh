#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns sec3
P=/var/lib/kubelet/seccomp/profiles/deny.json; backup $P; mkdir -p $(dirname $P)
echo '{"defaultAction":"SCMP_ACT_ALLOW","syscalls":[{"names":["mkdir","mkdirat","chmod","fchmod","fchmodat"],"action":"SCMP_ACT_ERRNO"}]}' > $P
kubectl -n sec3 apply -f - <<Y
apiVersion: v1
kind: Pod
metadata: {name: maker}
spec:
  nodeName: $NODE
  securityContext: {seccompProfile: {type: Localhost, localhostProfile: profiles/deny.json}}
  containers:
  - {name: c, image: "busybox:1.36", command: ["sleep","1d"]}
Y
echo "Lab Q14 ready. Read question.md"
