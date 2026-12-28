# Answer Q44. L7 AuthorizationPolicy

ALLOW policies are additive, so replace `allow-all` rather than adding a second one.

    spec:
      selector: {matchLabels: {app: web}}
      action: ALLOW
      rules:
      - to: [{operation: {methods: ["GET"]}}]

In ambient mode, L7 rules need a waypoint proxy and `targetRefs`.
