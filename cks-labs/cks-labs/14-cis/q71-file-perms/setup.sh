#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

for f in $APISERVER $KCM $SCHED $ETCD /etc/kubernetes/admin.conf; do
  stat -c '%a %U:%G %n' $f >> $BK/modes; chmod 666 $f
done
echo "Lab Q71 ready. Read question.md"
