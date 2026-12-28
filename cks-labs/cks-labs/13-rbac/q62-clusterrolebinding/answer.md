# Answer Q62. Remove cluster-wide access

kubectl delete clusterrolebinding lab-secret-read
    kubectl -n rb2 create rolebinding reader --clusterrole=lab-secret-read --serviceaccount=rb2:reader

A RoleBinding to a ClusterRole grants rights in one namespace only.
