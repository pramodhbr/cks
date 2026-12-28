#!/usr/bin/env bash
# Undo every lab change: restore host files, delete lab namespaces and cluster objects.
source "$(dirname "$0")/lib.sh"
set +e
while read -r f; do [ -n "$f" ] && rm -rf "$f"; done < $BK/created
(cd $BK/files && find . -type f) | while read -r f; do cp -a "$BK/files/${f#./}" "/${f#./}"; done
while read -r mode owner f; do chmod "$mode" "$f"; chown "$owner" "$f"; done < $BK/modes
[ -f $BK/labuser ] && userdel -r labdev
systemctl stop sysupd 2>/dev/null; rm -f /etc/systemd/system/multi-user.target.wants/sysupd.service
[ -f $BK/ufw ] && ufw --force disable
kubectl delete runtimeclass gvisor --ignore-not-found
systemctl daemon-reload; systemctl restart kubelet
systemctl is-active -q docker && systemctl restart docker
for s in falco falco-modern-bpf; do systemctl is-active -q $s && systemctl restart $s; done
echo "Waiting for API server..."; for i in $(seq 60); do kubectl get ns >/dev/null 2>&1 && break; sleep 3; done
kubectl delete validatingwebhookconfiguration lab-dead-webhook --ignore-not-found
kubectl delete ns -l cks-lab=true --wait=false
kubectl delete clusterrole,clusterrolebinding,csr,validatingadmissionpolicy,validatingadmissionpolicybinding -l cks-lab=true
kubectl uncordon "$NODE"
rm -rf $BK
echo "Reset done."
