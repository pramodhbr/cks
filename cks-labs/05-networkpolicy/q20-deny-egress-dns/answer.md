# Answer Q20. Default deny egress but keep DNS

apiVersion: networking.k8s.io/v1
    kind: NetworkPolicy
    metadata: {name: deny-egress, namespace: np2}
    spec:
      podSelector: {}
      policyTypes: [Egress]
      egress:
      - to:
        - namespaceSelector: {matchLabels: {kubernetes.io/metadata.name: kube-system}}
        ports:
        - {protocol: UDP, port: 53}
        - {protocol: TCP, port: 53}
