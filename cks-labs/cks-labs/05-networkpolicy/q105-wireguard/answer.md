# Answer Q105. Encrypt Pod traffic with WireGuard

cilium upgrade --reuse-values --set encryption.enabled=true --set encryption.type=wireguard
    kubectl -n kube-system rollout restart ds/cilium
    kubectl -n kube-system rollout status ds/cilium
    kubectl -n kube-system exec ds/cilium -- cilium-dbg status | grep Encryption

To undo, repeat the upgrade with `encryption.enabled=false`.
