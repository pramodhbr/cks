# Answer Q93. Disable anonymous authentication

Set `--anonymous-auth=false` in `kube-apiserver.yaml`.

The static Pod's health probes send no credentials, so the Pod may start restarting after this change. Check `kubectl -n kube-system describe pod` for probe 401s. On current versions you can instead remove the flag and use `--authentication-config` (mounted into the Pod) to allow anonymous access to health paths only:

    apiVersion: apiserver.config.k8s.io/v1
    kind: AuthenticationConfiguration
    anonymous:
      enabled: true
      conditions: [{path: /livez}, {path: /readyz}, {path: /healthz}]

In the exam, do exactly what the task asks.
