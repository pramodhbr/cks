# Answer Q53. Build a kubeconfig from a certificate

export KUBECONFIG=/root/sam.conf
    kubectl config set-credentials sam --client-certificate=/root/sam.crt --client-key=/root/sam.key --embed-certs
    kubectl config set-context sam --cluster=kubernetes --user=sam
    kubectl config use-context sam
    kubectl auth whoami

Check the cluster name with `kubectl config get-clusters`. The copied admin user remains in the file; delete it in real life.
