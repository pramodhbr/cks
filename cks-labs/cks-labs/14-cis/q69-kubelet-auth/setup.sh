#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

backup $KUBELET
sed -i '/^  anonymous:/,/enabled:/s/enabled: false/enabled: true/' $KUBELET
sed -i '/^authorization:/,/mode:/s/mode: Webhook/mode: AlwaysAllow/' $KUBELET
systemctl restart kubelet
echo "Lab Q69 ready. Read question.md"
