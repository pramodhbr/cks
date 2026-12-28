# Answer Q91. Disable automount on the ServiceAccount

kubectl -n rb7 patch sa default -p '{"automountServiceAccountToken":false}'
    kubectl -n rb7 rollout restart deploy web

A Pod-level `automountServiceAccountToken` value overrides the ServiceAccount.
