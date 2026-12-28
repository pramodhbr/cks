# Answer Q69. Harden kubelet authentication

In `/var/lib/kubelet/config.yaml` set `authentication.anonymous.enabled: false` and `authorization.mode: Webhook`, then `systemctl restart kubelet`. Check: `curl -sk https://localhost:10250/pods` returns Unauthorized.
