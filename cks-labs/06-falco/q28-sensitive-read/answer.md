# Answer Q28. Identify the noisy Pod

journalctl -u 'falco*' --since -2m | grep -i shadow

Use the container ID or Pod name in the alert (`crictl ps`, `crictl pods`), then `kubectl -n fa2 scale deploy two --replicas=0`.
