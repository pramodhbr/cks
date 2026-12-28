# Answer Q32. Find the process opening /dev/mem

- rule: Dev mem access
      desc: container opens /dev/mem
      condition: evt.type in (open, openat, openat2) and fd.name=/dev/mem and container
      output: "devmem pod=%k8s.pod.name ns=%k8s.ns.name"
      priority: CRITICAL

Restart Falco, read the journal, then `kubectl -n fa6 delete deploy probe`.
