# Answer Q113. Sign and verify an image

cd /root/cosign-lab
    IMG=ttl.sh/cks-$(head -c6 /dev/urandom | od -An -tx1 | tr -d ' \n'):1h
    cosign copy registry.k8s.io/pause:3.10 $IMG
    cosign generate-key-pair
    cosign sign --key cosign.key $IMG
    cosign verify --key cosign.pub $IMG
