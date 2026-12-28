# Answer Q8. Enforce baseline, warn restricted

kubectl label --dry-run=server ns pss2 pod-security.kubernetes.io/enforce=baseline
    # the warning lists violating Pods
    kubectl label ns pss2 pod-security.kubernetes.io/enforce=baseline pod-security.kubernetes.io/warn=restricted pod-security.kubernetes.io/audit=restricted
    kubectl -n pss2 delete pod bad

Enforcement never removes existing Pods by itself.
