# Answer Q94. Deployment waiting for a TLS Secret

`describe pod` names the missing Secret `shop-cert`.

    kubectl -n tl5 create secret tls shop-cert --cert=/root/shop5.crt --key=/root/shop5.key
    kubectl -n tl5 create ingress shop --class=nginx --rule="shop5.local/*=shop:80,tls=shop-cert"
    curl -kv --resolve shop5.local:<https-nodeport>:<node-ip> https://shop5.local:<https-nodeport>/
