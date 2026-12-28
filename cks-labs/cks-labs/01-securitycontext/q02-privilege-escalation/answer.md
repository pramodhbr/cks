# Answer Q2. Disable privilege escalation

The field exists only at container level, so set it on both containers.

    securityContext:
      allowPrivilegeEscalation: false

Check: `kubectl -n sc2 exec deploy/api -c sidecar -- grep NoNewPrivs /proc/1/status` shows `1`.
