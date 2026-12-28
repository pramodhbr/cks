#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need openssl
ns tl3; backup /root/shop.crt; backup /root/shop.key
openssl req -x509 -nodes -newkey rsa:2048 -days 1 -keyout /root/shop.key -out /root/shop.crt -subj /CN=shop.local -addext subjectAltName=DNS:shop.local 2>/dev/null
kubectl -n tl3 create secret generic shop-tls --from-file=cert=/root/shop.crt --from-file=key=/root/shop.key
kubectl -n tl3 run web --image=nginx:1.27 --labels=app=web --expose --port=80
kubectl -n tl3 create ingress web --class=nginx --rule="shop.local/*=web:80,tls=shop-tls"
echo "Lab Q76 ready. Read question.md"
