#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need openssl
D=$(mktemp -d)
for p in "dev-amy:/CN=amy/O=dev" "dev-raj:/CN=raj/O=dev" "dev-tom:/CN=tom/O=system:masters"; do
  n=${p%%:*}; subj=${p#*:}
  openssl req -newkey rsa:2048 -nodes -keyout $D/$n.key -subj "$subj" -out $D/$n.csr 2>/dev/null
  kubectl delete csr $n --ignore-not-found
  printf 'apiVersion: certificates.k8s.io/v1\nkind: CertificateSigningRequest\nmetadata: {name: %s, labels: {cks-lab: "true"}}\nspec:\n  request: %s\n  signerName: kubernetes.io/kube-apiserver-client\n  usages: [client auth]\n' $n $(base64 -w0 $D/$n.csr) | kubectl apply -f -
done
echo "Lab Q51 ready. Read question.md"
