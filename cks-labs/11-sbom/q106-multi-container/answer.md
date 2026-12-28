# Answer Q106. Remove one container by package version

bom generate --image alpine:<tag> | grep -A3 'PackageName: libcrypto1.1'
    bom generate --image alpine:3.16 -o /root/catalog.spdx
    kubectl -n sb6 edit deploy catalog     # delete the matching container
