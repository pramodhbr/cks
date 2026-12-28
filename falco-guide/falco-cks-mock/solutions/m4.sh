#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
line=$(journalctl -u $UNIT --since '1 min ago' --no-pager | grep /etc/shadow | tail -1)
pod=$(grep -oE 'k8s_pod_name=[^ )]+' <<< "$line" | cut -d= -f2) || true
if [ -z "$pod" ]; then
  id=$(grep -oE 'container_id=[0-9a-f]+' <<< "$line" | cut -d= -f2)
  sandbox=$(crictl ps -a --id "$id" -q | head -1)
  crictl ps -a --id "$sandbox"
  echo "Read the pod name from the line above"; exit 1
fi
dep=${pod%-*-*}
echo "$pod $dep" > /opt/cks/mock4/answer.txt
kubectl -n $NS scale deploy "$dep" --replicas=0
