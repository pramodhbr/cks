# Answer Q15. Default seccomp for the whole node

echo "seccompDefault: true" >> /var/lib/kubelet/config.yaml
    systemctl restart kubelet
    kubectl -n sec4 run t --image=nginx:1.27
    kubectl -n sec4 exec t -- grep Seccomp /proc/1/status   # 2
