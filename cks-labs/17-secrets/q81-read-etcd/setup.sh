#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need etcdctl
ns en2; backup /root/pw.txt
kubectl -n en2 create secret generic db --from-literal=password=S3cr3t-lab
echo "Lab Q81 ready. Read question.md"
