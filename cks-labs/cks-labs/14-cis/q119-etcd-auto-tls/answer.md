# Answer Q119. Disable etcd auto TLS

In `/etc/kubernetes/manifests/etcd.yaml` set `--auto-tls=false` and `--peer-auto-tls=false`. Wait for etcd to return, then run `kubectl get nodes`.
