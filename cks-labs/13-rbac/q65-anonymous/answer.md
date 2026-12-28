# Answer Q65. Anonymous users have access

kubectl get rolebinding,clusterrolebinding -A -o wide | grep -E "system:anonymous|system:unauthenticated"
    kubectl -n rb5 delete rolebinding anon

Keep the built-in `system:public-info-viewer` binding.
