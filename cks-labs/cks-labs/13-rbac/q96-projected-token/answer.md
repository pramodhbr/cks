# Answer Q96. Short-lived projected token

kubectl -n rb8 patch sa pay -p '{"automountServiceAccountToken":false}'

Add to the Pod template:

    containers:
    - name: c
      volumeMounts: [{name: api-token, mountPath: /var/run/secrets/tokens, readOnly: true}]
    volumes:
    - name: api-token
      projected:
        sources:
        - serviceAccountToken: {path: token, expirationSeconds: 1200}
