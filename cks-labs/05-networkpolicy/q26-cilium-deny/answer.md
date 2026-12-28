# Answer Q26. Cilium explicit deny

Deny rules win over allow rules.

    apiVersion: cilium.io/v2
    kind: CiliumNetworkPolicy
    metadata: {name: deny-untrusted, namespace: np8}
    spec:
      endpointSelector: {matchLabels: {app: web}}
      ingressDeny:
      - fromEndpoints: [{matchLabels: {role: untrusted}}]
