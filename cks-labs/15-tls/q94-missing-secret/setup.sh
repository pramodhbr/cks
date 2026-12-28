#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need openssl
ns tl5; backup /root/shop5.crt; backup /root/shop5.key
openssl req -x509 -nodes -newkey rsa:2048 -days 1 -keyout /root/shop5.key -out /root/shop5.crt -subj /CN=shop5.local -addext subjectAltName=DNS:shop5.local 2>/dev/null
kubectl -n tl5 apply -f - <<'Y'
apiVersion: apps/v1
kind: Deployment
metadata: {name: shop}
spec:
  selector: {matchLabels: {app: shop}}
  template:
    metadata: {labels: {app: shop}}
    spec:
      containers:
      - name: c
        image: nginx:1.27
        volumeMounts: [{name: tls, mountPath: /etc/tls, readOnly: true}]
      volumes: [{name: tls, secret: {secretName: shop-cert}}]
Y
kubectl -n tl5 expose deploy shop --port=80
echo "Lab Q94 ready. Read question.md"
