# Answer Q10. Someone relaxed the policy

kubectl label ns pss4 pod-security.kubernetes.io/enforce=restricted pod-security.kubernetes.io/enforce-version=latest --overwrite
    kubectl -n pss4 run t --image=nginx --privileged   # Forbidden
