# Answer Q19. Default deny ingress

apiVersion: networking.k8s.io/v1
    kind: NetworkPolicy
    metadata: {name: deny-ingress, namespace: np1}
    spec:
      podSelector: {}
      policyTypes: [Ingress]

Test: `kubectl run t --rm -it --image=busybox:1.36 -- wget -qO- -T2 web.np1` must time out.
