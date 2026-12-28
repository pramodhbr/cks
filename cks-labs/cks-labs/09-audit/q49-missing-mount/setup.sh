#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

F=/etc/kubernetes/audit-mm/policy.yaml; backup $F; mkdir -p $(dirname $F)
printf 'apiVersion: audit.k8s.io/v1\nkind: Policy\nrules:\n- level: Metadata\n' > $F
set_flag $APISERVER --audit-policy-file $F
set_flag $APISERVER --audit-log-path /var/log/kubernetes/audit-mm/audit.log
echo "Lab Q49 ready. Read question.md"
