#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

set_flag $ETCD --auto-tls true
set_flag $ETCD --peer-auto-tls true
echo "Lab Q119 ready. Read question.md"
