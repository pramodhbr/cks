# Answer Q4. Read-only root filesystem breaks the app

`kubectl -n sc4 logs logger` shows the write failing. Mount an emptyDir at the write path and recreate the Pod.

    volumeMounts: [{name: logs, mountPath: /var/log/app}]
    volumes: [{name: logs, emptyDir: {}}]
