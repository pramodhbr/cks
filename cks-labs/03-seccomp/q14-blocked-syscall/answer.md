# Answer Q14. Profile blocks a needed syscall

Remove `mkdir` and `mkdirat` from the `names` list, then recreate the Pod (profiles are read at container creation).

    kubectl -n sec3 get pod maker -o yaml > m.yaml && kubectl replace --force -f m.yaml
    kubectl -n sec3 exec maker -- mkdir /tmp/ok
