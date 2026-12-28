#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

set_flag $ETCD --client-cert-auth false
set_flag $ETCD --peer-client-cert-auth false
echo "Lab Q70 ready. Read question.md"
