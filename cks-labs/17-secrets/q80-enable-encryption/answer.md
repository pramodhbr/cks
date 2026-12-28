# Answer Q80. Encrypt Secrets at rest

`/etc/kubernetes/enc/enc.yaml`:

    apiVersion: apiserver.config.k8s.io/v1
    kind: EncryptionConfiguration
    resources:
    - resources: [secrets]
      providers:
      - aescbc:
          keys: [{name: key1, secret: <head -c32 /dev/urandom | base64>}]
      - identity: {}

Add `--encryption-provider-config=/etc/kubernetes/enc/enc.yaml` plus a volume and mount for `/etc/kubernetes/enc`. Then:

    kubectl get secrets -n en1 -o json | kubectl replace -f -
    ETCDCTL_API=3 etcdctl --cacert=/etc/kubernetes/pki/etcd/ca.crt --cert=/etc/kubernetes/pki/etcd/server.crt --key=/etc/kubernetes/pki/etcd/server.key get /registry/secrets/en1/old | hexdump -C

The value starts with `k8s:enc:aescbc:v1:key1`. Note that `reset.sh` cannot decrypt Secrets already rewritten: before resetting, put `identity` first and rewrite them again.
