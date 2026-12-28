# Answer Q50. Issue a client certificate

openssl genrsa -out jane.key 2048
    openssl req -new -key jane.key -subj "/CN=jane" -out jane.csr
    cat <<Y | kubectl apply -f -
    apiVersion: certificates.k8s.io/v1
    kind: CertificateSigningRequest
    metadata: {name: jane, labels: {cks-lab: "true"}}
    spec:
      request: $(base64 -w0 jane.csr)
      signerName: kubernetes.io/kube-apiserver-client
      usages: [client auth]
    Y
    kubectl certificate approve jane
    kubectl get csr jane -o jsonpath='{.status.certificate}' | base64 -d > jane.crt
    kubectl -n cs1 create role pr --verb=list --resource=pods
    kubectl -n cs1 create rolebinding pr --role=pr --user=jane
