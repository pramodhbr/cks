# Answer Q70. etcd does not require client certificates

Set both `--client-cert-auth=true` and `--peer-client-cert-auth=true` in `/etc/kubernetes/manifests/etcd.yaml`. Wait for etcd and the API server to return.
