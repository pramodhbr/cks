# Answer Q117. Verify a running binary and a signature

cd /root/binlab
    V=$(kubectl version -o json | jq -r .serverVersion.gitVersion)
    ID=$(crictl ps --name kube-apiserver -q)
    PID=$(crictl inspect $ID | jq .info.pid)
    sha256sum /proc/$PID/root/usr/local/bin/kube-apiserver
    curl -sL https://dl.k8s.io/$V/bin/linux/amd64/kube-apiserver.sha256

    B=https://dl.k8s.io/release/$V/bin/linux/amd64
    for f in kubectl kubectl.sig kubectl.cert; do curl -sLO $B/$f; done
    cosign verify-blob kubectl --signature kubectl.sig --certificate kubectl.cert \
      --certificate-identity krel-staging@k8s-releng-prod.iam.gserviceaccount.com \
      --certificate-oidc-issuer https://accounts.google.com

If your cosign version rejects these flags, check the Kubernetes "Verify Signed Artifacts" page.
