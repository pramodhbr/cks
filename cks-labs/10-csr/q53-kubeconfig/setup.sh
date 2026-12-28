#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need openssl
for f in sam.key sam.crt sam.conf; do backup /root/$f; done
openssl req -newkey rsa:2048 -nodes -keyout /root/sam.key -subj /CN=sam -out /tmp/sam.csr 2>/dev/null
openssl x509 -req -in /tmp/sam.csr -CA /etc/kubernetes/pki/ca.crt -CAkey /etc/kubernetes/pki/ca.key -CAcreateserial -days 1 -out /root/sam.crt 2>/dev/null
cp /etc/kubernetes/admin.conf /root/sam.conf
echo "Lab Q53 ready. Read question.md"
