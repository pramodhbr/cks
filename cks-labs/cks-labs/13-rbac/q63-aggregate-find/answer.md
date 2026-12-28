# Answer Q63. Find the hidden grant

Grants can target groups, not only the account name.

    kubectl -n rb3 get rolebinding -o wide
    kubectl -n rb3 delete rolebinding ops-helper
    kubectl auth can-i delete pods -n rb3 --as=system:serviceaccount:rb3:viewer --as-group=system:serviceaccounts:rb3
