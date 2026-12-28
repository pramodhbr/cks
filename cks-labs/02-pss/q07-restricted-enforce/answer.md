# Answer Q7. Deployment blocked by restricted

The error is on the ReplicaSet: `kubectl -n pss1 describe rs`. Add to the container:

    securityContext:
      runAsNonRoot: true
      runAsUser: 1000
      allowPrivilegeEscalation: false
      capabilities: {drop: ["ALL"]}
      seccompProfile: {type: RuntimeDefault}
