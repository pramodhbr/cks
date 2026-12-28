# Answer Q88. Delete Pods that are not immutable

kubectl -n im1 get pods -o yaml | grep -nE "^    name:|privileged|readOnlyRootFilesystem|emptyDir"
    kubectl -n im1 delete pod writable root-priv scratch

The exam wording defines what counts, so follow it.
