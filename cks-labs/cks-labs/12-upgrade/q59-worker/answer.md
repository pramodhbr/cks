# Answer Q59. Upgrade a worker node

kubectl drain node01 --ignore-daemonsets --delete-emptydir-data
    ssh node01
    # point the apt repo at the target minor (pkgs.k8s.io) if it changes
    apt-mark unhold kubeadm && apt-get update && apt-get install -y kubeadm=<ver> && apt-mark hold kubeadm
    kubeadm upgrade node
    apt-mark unhold kubelet kubectl && apt-get install -y kubelet=<ver> kubectl=<ver> && apt-mark hold kubelet kubectl
    systemctl daemon-reload && systemctl restart kubelet
    exit
    kubectl uncordon node01
