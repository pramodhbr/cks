# Answer Q51. Review pending CSRs

Decode each request before deciding.

    kubectl get csr dev-tom -o jsonpath='{.spec.request}' | base64 -d | openssl req -noout -subject
    kubectl certificate approve dev-amy dev-raj
    kubectl certificate deny dev-tom

The name of a CSR proves nothing; the subject does.
