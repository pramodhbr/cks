# Answer Q3. Drop all capabilities, add one

Capabilities are immutable on a running Pod. Export, edit, replace.

    kubectl -n sc3 get pod net -o yaml > net.yaml
    # capabilities: {drop: ["ALL"], add: ["NET_BIND_SERVICE"]}
    kubectl replace --force -f net.yaml

Kubernetes names have no `CAP_` prefix.
