# Answer Q41. Enforce STRICT mTLS

apiVersion: security.istio.io/v1
    kind: PeerAuthentication
    metadata: {name: default, namespace: is2}
    spec: {mtls: {mode: STRICT}}

`kubectl -n is2-out exec client -- curl -s web.is2` now fails.
