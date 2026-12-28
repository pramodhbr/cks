# Answer Q33. NodeRestriction is missing

Set `--enable-admission-plugins=NodeRestriction` (keeping others you need) in `kube-apiserver.yaml`. Wait for restart, then:

    KUBECONFIG=/etc/kubernetes/kubelet.conf kubectl label node $(hostname) node-restriction.kubernetes.io/owner=x   # forbidden
