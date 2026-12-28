# Answer Q46. Write a layered audit policy

First match wins, so order matters.

    apiVersion: audit.k8s.io/v1
    kind: Policy
    omitStages: [RequestReceived]
    rules:
    - level: None
      users: ["system:kube-proxy"]
      verbs: [get, list, watch]
    - level: Metadata
      resources: [{group: "", resources: [secrets, configmaps]}]
    - level: RequestResponse
      namespaces: [au2]
      resources: [{group: "", resources: [pods]}]
    - level: Request
