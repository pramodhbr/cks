# Answer Q12. Apply RuntimeDefault

Pod level under `spec.template.spec`:

    securityContext:
      seccompProfile: {type: RuntimeDefault}

Check: `kubectl -n sec1 exec deploy/web -- grep Seccomp /proc/1/status` shows `2`.
