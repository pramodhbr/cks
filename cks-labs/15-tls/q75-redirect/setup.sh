#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need openssl
ns tl2
openssl req -x509 -nodes -newkey rsa:2048 -days 1 -keyout /tmp/t.key -out /tmp/t.crt -subj /CN=app.local 2>/dev/null
kubectl -n tl2 create secret tls app-tls --cert=/tmp/t.crt --key=/tmp/t.key
kubectl -n tl2 run web --image=nginx:1.27 --labels=app=web --expose --port=80
kubectl -n tl2 create ingress web --class=nginx --rule="app.local/*=web:80,tls=app-tls" --annotation nginx.ingress.kubernetes.io/ssl-redirect=false
echo "Lab Q75 ready. Read question.md"
