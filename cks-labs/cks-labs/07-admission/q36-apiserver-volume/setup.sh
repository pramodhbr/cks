#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

set_flag $APISERVER --admission-control-config-file /etc/kubernetes/missing/admission.yaml
echo "Lab Q36 ready. Read question.md"
