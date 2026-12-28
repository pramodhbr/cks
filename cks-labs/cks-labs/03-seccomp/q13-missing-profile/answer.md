# Answer Q13. Localhost profile not found

`describe pod` reports the profile cannot be loaded. Paths are relative to `/var/lib/kubelet/seccomp/`.

    mkdir -p /var/lib/kubelet/seccomp/profiles
    cp /root/audit.json /var/lib/kubelet/seccomp/profiles/
    # the kubelet retries; delete and recreate the Pod if you do not want to wait
