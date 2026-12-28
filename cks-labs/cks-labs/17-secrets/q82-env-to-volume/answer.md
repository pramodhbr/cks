# Answer Q82. Move a Secret from env to a volume

Remove `env`, then add and `kubectl replace --force`:

    volumeMounts: [{name: creds, mountPath: /etc/creds, readOnly: true}]
    volumes: [{name: creds, secret: {secretName: creds}}]
