#!/usr/bin/env bash
# Shared helpers. Run setup scripts as root on the control-plane node of a DISPOSABLE cluster.
set -euo pipefail
export KUBECONFIG=${KUBECONFIG:-/etc/kubernetes/admin.conf}
BK=/root/cks-backup
APISERVER=/etc/kubernetes/manifests/kube-apiserver.yaml
KCM=/etc/kubernetes/manifests/kube-controller-manager.yaml
SCHED=/etc/kubernetes/manifests/kube-scheduler.yaml
ETCD=/etc/kubernetes/manifests/etcd.yaml
KUBELET=/var/lib/kubelet/config.yaml
NODE=$(hostname)
mkdir -p $BK/files; touch $BK/created $BK/modes

need() { for c in "$@"; do command -v "$c" >/dev/null || { echo "Missing tool: $c"; exit 1; }; done; }
ns() { kubectl create ns "$1" --dry-run=client -o yaml | kubectl apply -f - >/dev/null; kubectl label ns "$1" cks-lab=true --overwrite >/dev/null; }
# Call before touching a host file. Keeps the FIRST copy only.
backup() {
  if [ -e "$1" ]; then
    if [ ! -e "$BK/files$1" ] && ! grep -qx "$1" $BK/created; then
      mkdir -p "$BK/files$(dirname "$1")"; cp -a "$1" "$BK/files$1"; fi
  else echo "$1" >> $BK/created; fi
}
# set_flag <manifest> <--name> <value>
set_flag() {
  backup "$1"
  if grep -q -- "- $2=" "$1"; then sed -i "s|- $2=.*|- $2=$3|" "$1"
  else sed -i "0,/^    - --/s||    - $2=$3\n&|" "$1"; fi
}
del_flag() { backup "$1"; sed -i "/- $2=/d" "$1"; }
