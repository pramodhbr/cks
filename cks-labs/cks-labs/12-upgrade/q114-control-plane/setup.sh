#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

kubectl get nodes
grep pkgs.k8s.io /etc/apt/sources.list.d/kubernetes.list
echo "Lab Q114 ready. Read question.md"
