# Answer Q73. Kubelet read-only port

Set `readOnlyPort: 0` and `protectKernelDefaults: true`, restart the kubelet and check `systemctl status kubelet`. If it fails on a sysctl, the log names the value to set.
