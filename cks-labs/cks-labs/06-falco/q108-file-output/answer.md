# Answer Q108. Override output and log to a file

`falco_rules.local.yaml`:

    - rule: Terminal shell in container
      output: "shell,%evt.time,%user.uid,%container.id,%k8s.pod.name"
      override:
        output: replace

In `falco.yaml`:

    file_output:
      enabled: true
      keep_alive: false
      filename: /var/log/falco/alerts.log

    mkdir -p /var/log/falco && falco --dry-run && systemctl restart falco-modern-bpf
