#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

backup /etc/kubernetes/audit/policy.yaml; backup $APISERVER
mkdir -p /etc/kubernetes/audit /var/log/kubernetes/audit
printf 'apiVersion: audit.k8s.io/v1\nkind: Policy\nrules:\n- level: Metadata\n' > /etc/kubernetes/audit/policy.yaml
echo "Lab Q45 ready. Read question.md"
