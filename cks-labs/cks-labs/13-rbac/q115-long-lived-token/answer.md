# Answer Q115. Remove long-lived token Secrets

kubectl -n rb9 get secrets --field-selector type=kubernetes.io/service-account-token
    kubectl -n rb9 delete secret ci-token

Use `kubectl create token old-ci --duration=20m` when a short-lived token is needed.
