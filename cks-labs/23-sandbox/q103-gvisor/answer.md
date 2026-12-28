# Answer Q103. Run a Pod in a gVisor sandbox

apiVersion: node.k8s.io/v1
    kind: RuntimeClass
    metadata: {name: gvisor}
    handler: runsc
    ---
    apiVersion: v1
    kind: Pod
    metadata: {name: sandboxed, namespace: sb-gv}
    spec:
      runtimeClassName: gvisor
      containers: [{name: c, image: "nginx:1.27"}]

`kubectl -n sb-gv exec sandboxed -- dmesg` mentions gVisor.
