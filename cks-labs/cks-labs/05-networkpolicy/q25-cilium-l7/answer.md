# Answer Q25. Cilium HTTP rule

apiVersion: cilium.io/v2
    kind: CiliumNetworkPolicy
    metadata: {name: get-only, namespace: np7}
    spec:
      endpointSelector: {matchLabels: {app: web}}
      ingress:
      - fromEndpoints: [{matchLabels: {role: client}}]
        toPorts:
        - ports: [{port: "80", protocol: TCP}]
          rules:
            http: [{method: GET, path: "/"}]

A POST returns 403 `Access denied`.
