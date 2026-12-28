# Answer Q76. Wrong certificate served

The Secret is Opaque with the wrong keys. It needs type `kubernetes.io/tls` with `tls.crt` and `tls.key`.

    kubectl -n tl3 delete secret shop-tls
    kubectl -n tl3 create secret tls shop-tls --cert=/root/shop.crt --key=/root/shop.key
