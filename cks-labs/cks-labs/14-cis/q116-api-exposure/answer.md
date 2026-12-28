# Answer Q116. Take the API server off a NodePort

Remove `--kubernetes-service-node-port` from `kube-apiserver.yaml`. After the API server restarts:

    kubectl delete svc kubernetes      # it is recreated automatically
    kubectl get svc kubernetes         # ClusterIP
