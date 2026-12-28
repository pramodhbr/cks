#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns sec2
backup /root/audit.json; backup /var/lib/kubelet/seccomp/profiles/audit.json
echo '{"defaultAction":"SCMP_ACT_LOG"}' > /root/audit.json
rm -f /var/lib/kubelet/seccomp/profiles/audit.json
kubectl -n sec2 apply -f - <<Y
apiVersion: v1
kind: Pod
metadata: {name: audit-pod}
spec:
  nodeName: $NODE
  securityContext: {seccompProfile: {type: Localhost, localhostProfile: profiles/audit.json}}
  containers:
  - {name: c, image: "nginx:1.27"}
Y
echo "Lab Q13 ready. Read question.md"
