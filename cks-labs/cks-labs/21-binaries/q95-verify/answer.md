# Answer Q95. Verify platform binaries

cd /root/release && sha256sum -c checksums.txt
    rm kubelet

In real life download the checksum from `dl.k8s.io/<version>/bin/linux/amd64/<name>.sha256`.
