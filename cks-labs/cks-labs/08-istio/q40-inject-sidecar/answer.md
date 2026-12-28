# Answer Q40. Enable sidecar injection

kubectl label ns is1 istio-injection=enabled
    kubectl -n is1 rollout restart deploy web
    kubectl -n is1 get pods   # 2/2 (native sidecar also counts)

In ambient mode the label is `istio.io/dataplane-mode=ambient` and no restart is needed.
