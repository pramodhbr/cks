# Answer Q6. Find and remove risky workloads

kubectl -n sc6 get deploy -o yaml | grep -nE "name:|privileged|hostPID|hostNetwork|hostIPC"
    kubectl -n sc6 scale deploy beta delta --replicas=0
