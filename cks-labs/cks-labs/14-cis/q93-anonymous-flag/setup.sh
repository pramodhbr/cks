#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

set_flag $APISERVER --anonymous-auth true
echo "Lab Q93 ready. Read question.md"
