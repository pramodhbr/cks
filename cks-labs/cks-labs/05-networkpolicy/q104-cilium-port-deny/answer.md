# Answer Q104. Deny one egress port with Cilium

A deny rule alone would put egress into default deny, so keep an allow rule too.

    apiVersion: cilium.io/v2
    kind: CiliumNetworkPolicy
    metadata: {name: no-smtp, namespace: np9}
    spec:
      endpointSelector: {matchLabels: {app: scraper}}
      egress: [{toEntities: [all]}]
      egressDeny:
      - toEntities: [all]
        toPorts: [{ports: [{port: "25", protocol: TCP}]}]
