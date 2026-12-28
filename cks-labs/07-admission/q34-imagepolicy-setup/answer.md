# Answer Q34. Enable ImagePolicyWebhook

1. Edit both files (`defaultAllow: false`, server URL).
2. Back up the manifest outside `/etc/kubernetes/manifests`.
3. Add flags:

        - --enable-admission-plugins=NodeRestriction,ImagePolicyWebhook
        - --admission-control-config-file=/etc/kubernetes/admission/config.yaml

4. Add the mount and volume:

        volumeMounts:
        - {name: adm, mountPath: /etc/kubernetes/admission, readOnly: true}
        volumes:
        - name: adm
          hostPath: {path: /etc/kubernetes/admission, type: DirectoryOrCreate}

`kubectl run t --image=nginx` is now rejected.
