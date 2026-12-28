# Answer Q37. LimitRanger default limits

apiVersion: v1
    kind: LimitRange
    metadata: {name: defaults, namespace: ad5}
    spec:
      limits:
      - type: Container
        default: {cpu: 200m, memory: 128Mi}
        defaultRequest: {cpu: 100m, memory: 64Mi}
