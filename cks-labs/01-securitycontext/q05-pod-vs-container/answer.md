# Answer Q5. Container setting overrides pod setting

The container-level `runAsUser: 0` overrides the pod level. Delete it and `kubectl replace --force`. Verify: `kubectl -n sc5 exec ids -- id`.
