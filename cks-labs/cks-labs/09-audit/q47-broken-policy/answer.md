# Answer Q47. Audit policy breaks the API server

The pod log shows an invalid audit level. Change `Metadatta` to `Metadata` in `/etc/kubernetes/audit-lab.yaml`. Then force a restart, because editing only the policy file does not restart the Pod: move the manifest to `/root`, wait, move it back.
