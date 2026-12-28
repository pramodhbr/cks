# Answer Q49. Audit flags without mounts

The files exist on the host but not inside the static Pod. Add `volumeMounts` and `hostPath` volumes for `/etc/kubernetes/audit-mm` and `/var/log/kubernetes/audit-mm` (as in the enable lab).
