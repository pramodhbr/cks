# Answer Q52. Delegate certificate approval

apiVersion: rbac.authorization.k8s.io/v1
    kind: ClusterRole
    metadata: {name: csr-approver, labels: {cks-lab: "true"}}
    rules:
    - {apiGroups: [certificates.k8s.io], resources: [certificatesigningrequests], verbs: [get, list, watch]}
    - {apiGroups: [certificates.k8s.io], resources: [certificatesigningrequests/approval], verbs: [update]}
    - apiGroups: [certificates.k8s.io]
      resources: [signers]
      resourceNames: ["kubernetes.io/kube-apiserver-client"]
      verbs: [approve]

    kubectl create clusterrolebinding csr-approver --clusterrole=csr-approver --serviceaccount=cs3:approver
    kubectl label clusterrolebinding csr-approver cks-lab=true
