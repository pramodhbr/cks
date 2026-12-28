#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

stat -c '%a %U:%G %n' /var/lib/etcd >> $BK/modes
chmod 755 /var/lib/etcd; chown root:root /var/lib/etcd
echo "Lab Q72 ready. Read question.md"
