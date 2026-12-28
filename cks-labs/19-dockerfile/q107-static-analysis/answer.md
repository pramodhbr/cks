# Answer Q107. Kubesec and KubeLinter

kubesec scan /root/df4/pod.yaml
    kube-linter lint /root/df4/pod.yaml

Remove `hostPID`, `privileged` and the added capability. Pin the image tag, run as non-root, set `readOnlyRootFilesystem` and resource limits, then rescan.
