# Q108. Override output and log to a file

Make rule `Terminal shell in container` print only `shell,%evt.time,%user.uid,%container.id,%k8s.pod.name`, without editing the default rules. Also write alerts to `/var/log/falco/alerts.log`.
