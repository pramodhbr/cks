# Answer Q92. Harden an open API server

In `kube-apiserver.yaml` set `--authorization-mode=Node,RBAC` and `--enable-admission-plugins=NodeRestriction`. Then `kubectl delete clusterrolebinding lab-anon`.

Check: `curl -sk https://localhost:6443/api/v1/secrets` is forbidden.
