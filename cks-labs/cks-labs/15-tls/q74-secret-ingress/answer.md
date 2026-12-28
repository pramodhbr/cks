# Answer Q74. TLS secret and Ingress

kubectl -n tl1 create secret tls web-tls --cert=/root/tls.crt --key=/root/tls.key
    kubectl -n tl1 create ingress web --class=nginx --rule="secure.local/*=web:80,tls=web-tls"
