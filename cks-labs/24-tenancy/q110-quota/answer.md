# Answer Q110. Isolate a tenant

kubectl -n tenant-a create quota limits --hard=pods=4,requests.cpu=1

    apiVersion: networking.k8s.io/v1
    kind: NetworkPolicy
    metadata: {name: same-ns-only, namespace: tenant-a}
    spec:
      podSelector: {}
      policyTypes: [Ingress]
      ingress: [{from: [{podSelector: {}}]}]

With a CPU quota, new Pods must declare requests; add a LimitRange for defaults.
