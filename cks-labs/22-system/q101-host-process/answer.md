# Answer Q101. Trace a host port back to a Pod

ss -lntp | grep 5555
    cat /proc/<pid>/cgroup          # contains the container ID
    crictl ps --id <id>; crictl pods
    kubectl -n hp1 scale deploy metrics --replicas=0
