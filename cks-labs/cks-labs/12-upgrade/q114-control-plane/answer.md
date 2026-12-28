# Answer Q114. Upgrade the control plane node

Change the minor version in `/etc/apt/sources.list.d/kubernetes.list` and refresh its signing key if needed.

    apt-get update && apt-cache madison kubeadm
    apt-mark unhold kubeadm && apt-get install -y kubeadm=<ver> && apt-mark hold kubeadm
    kubeadm upgrade plan
    kubeadm upgrade apply v<x.y.z>
    kubectl drain <node> --ignore-daemonsets
    apt-mark unhold kubelet kubectl && apt-get install -y kubelet=<ver> kubectl=<ver>
    apt-mark hold kubelet kubectl
    systemctl daemon-reload && systemctl restart kubelet
    kubectl uncordon <node>
