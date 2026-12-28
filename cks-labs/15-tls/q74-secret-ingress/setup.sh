#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need openssl
ns tl1; backup /root/tls.crt; backup /root/tls.key
openssl req -x509 -nodes -newkey rsa:2048 -days 1 -keyout /root/tls.key -out /root/tls.crt -subj /CN=secure.local -addext subjectAltName=DNS:secure.local 2>/dev/null
kubectl -n tl1 run web --image=nginx:1.27 --labels=app=web --expose --port=80
echo "Lab Q74 ready. Read question.md"
