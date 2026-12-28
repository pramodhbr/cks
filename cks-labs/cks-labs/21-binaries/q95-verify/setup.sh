#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

D=/root/release; backup $D; mkdir -p $D
cp "$(command -v kubectl)" "$(command -v kubelet)" "$(command -v kubeadm)" $D/
(cd $D && sha256sum kubectl kubelet kubeadm > checksums.txt)
echo tampered >> $D/kubelet
echo "Lab Q95 ready. Read question.md"
