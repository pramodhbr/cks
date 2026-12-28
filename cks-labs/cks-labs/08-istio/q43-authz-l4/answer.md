# Answer Q43. L4 AuthorizationPolicy

apiVersion: security.istio.io/v1
    kind: AuthorizationPolicy
    metadata: {name: web-allow, namespace: is4}
    spec:
      selector: {matchLabels: {app: web}}
      action: ALLOW
      rules:
      - from: [{source: {principals: ["cluster.local/ns/is4/sa/frontend"]}}]

PeerAuthentication controls transport security; AuthorizationPolicy controls who may do what.
