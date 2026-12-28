# Answer Q67. Fix API server findings

kube-bench run --targets master | grep FAIL

Set `--profiling=false` and `--authorization-mode=Node,RBAC`. Re-run the specific check with `--check <id>` (IDs differ between benchmark versions).
