#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns pss4
kubectl label ns pss4 pod-security.kubernetes.io/enforce=privileged pod-security.kubernetes.io/warn=restricted --overwrite
echo "Lab Q10 ready. Read question.md"
