# Answer Q24. Allow only one namespace

apiVersion: networking.k8s.io/v1
    kind: NetworkPolicy
    metadata: {name: from-app, namespace: np6-data}
    spec:
      podSelector: {}
      policyTypes: [Ingress]
      ingress:
      - from: [{namespaceSelector: {matchLabels: {kubernetes.io/metadata.name: np6-app}}}]
        ports: [{port: 80}]
