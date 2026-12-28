#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

F=/etc/kubernetes/audit-lab.yaml; backup $F; backup $APISERVER
printf 'apiVersion: audit.k8s.io/v1\nkind: Policy\nrules:\n- level: Metadatta\n' > $F
set_flag $APISERVER --audit-policy-file $F
set_flag $APISERVER --audit-log-path -
sed -i "0,/^    volumeMounts:$/s||&\n    - {name: audit-lab, mountPath: $F, readOnly: true}|" $APISERVER
sed -i "0,/^  volumes:$/s||&\n  - {name: audit-lab, hostPath: {path: $F, type: File}}|" $APISERVER
echo "Lab Q47 ready. Read question.md"
