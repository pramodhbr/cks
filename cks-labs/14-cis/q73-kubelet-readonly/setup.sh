#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

backup $KUBELET
sed -i '/^readOnlyPort:/d;/^protectKernelDefaults:/d' $KUBELET
echo 'readOnlyPort: 10255' >> $KUBELET
systemctl restart kubelet
echo "Lab Q73 ready. Read question.md"
