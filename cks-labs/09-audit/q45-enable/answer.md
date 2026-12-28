# Answer Q45. Enable auditing

Flags:

    - --audit-policy-file=/etc/kubernetes/audit/policy.yaml
    - --audit-log-path=/var/log/kubernetes/audit/audit.log
    - --audit-log-maxage=5
    - --audit-log-maxbackup=3
    - --audit-log-maxsize=10

Mounts and volumes:

    volumeMounts:
    - {name: audit-policy, mountPath: /etc/kubernetes/audit/policy.yaml, readOnly: true}
    - {name: audit-log, mountPath: /var/log/kubernetes/audit}
    volumes:
    - {name: audit-policy, hostPath: {path: /etc/kubernetes/audit/policy.yaml, type: File}}
    - {name: audit-log, hostPath: {path: /var/log/kubernetes/audit, type: DirectoryOrCreate}}
