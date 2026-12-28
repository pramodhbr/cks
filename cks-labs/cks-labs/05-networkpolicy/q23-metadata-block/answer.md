# Answer Q23. Block the cloud metadata endpoint

apiVersion: networking.k8s.io/v1
    kind: NetworkPolicy
    metadata: {name: no-metadata, namespace: np5}
    spec:
      podSelector: {}
      policyTypes: [Egress]
      egress:
      - to:
        - ipBlock: {cidr: 0.0.0.0/0, except: [169.254.169.254/32]}

DNS still works if CoreDNS Pods fall inside the CIDR; with Cilium, add an explicit namespaceSelector rule for in-cluster traffic.
