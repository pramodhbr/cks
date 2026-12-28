#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

set_flag $APISERVER --kubernetes-service-node-port 31000
echo "Lab Q116 ready. Read question.md"
