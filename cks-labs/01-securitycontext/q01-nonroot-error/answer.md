# Answer Q1. Pod stuck because it must not run as root

`kubectl -n sc1 describe pod` shows `CreateContainerConfigError: container has runAsNonRoot and image will run as root`.

    kubectl -n sc1 edit deploy web
    # pod or container securityContext:
    #   runAsNonRoot: true
    #   runAsUser: 1000
