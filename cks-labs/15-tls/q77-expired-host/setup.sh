#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need openssl
ns tl4
openssl req -x509 -nodes -newkey rsa:2048 -days 1 -keyout /tmp/a.key -out /tmp/a.crt -subj /CN=api.local -addext subjectAltName=DNS:api.local 2>/dev/null
kubectl -n tl4 create secret tls api-tls --cert=/tmp/a.crt --key=/tmp/a.key
kubectl -n tl4 run web --image=nginx:1.27 --labels=app=web --expose --port=80
kubectl -n tl4 create ingress web --class=nginx --rule="apii.local/*=web:80,tls=api-tls"
echo "Lab Q77 ready. Read question.md"
