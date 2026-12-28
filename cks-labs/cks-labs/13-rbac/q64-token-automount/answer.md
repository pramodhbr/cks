# Answer Q64. Stop token automounting

kubectl -n rb4 create sa web-sa
    kubectl -n rb4 set sa deploy/web web-sa
    kubectl -n rb4 patch deploy web -p '{"spec":{"template":{"spec":{"automountServiceAccountToken":false}}}}'
    kubectl -n rb4 exec deploy/web -- ls /var/run/secrets/kubernetes.io/serviceaccount   # fails
