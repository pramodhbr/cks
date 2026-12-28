# Answer Q61. Reduce an over-broad Role

kubectl -n rb1 edit role app   # apiGroups [""], resources [pods], verbs [get, list]
    kubectl auth can-i --list -n rb1 --as=system:serviceaccount:rb1:app
