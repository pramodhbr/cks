# Answer Q58. Drain blocked by a PodDisruptionBudget

kubectl drain <node> --ignore-daemonsets --delete-emptydir-data --force
    kubectl -n up1 get pdb

Lower the budget (`kubectl -n up1 delete pdb guarded`, then recreate with `--min-available=1`; with no spare node, delete it). `--force` removes unmanaged Pods for good. Finish with `kubectl uncordon <node>`.
