#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need kube-bench
set_flag $APISERVER --profiling true
set_flag $APISERVER --authorization-mode Node,RBAC,AlwaysAllow
echo "Lab Q67 ready. Read question.md"
