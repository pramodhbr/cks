#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

set_flag $APISERVER --enable-admission-plugins NodeRestriction,ImagePolicyWebHooks
echo "Lab Q35 ready. Read question.md"
