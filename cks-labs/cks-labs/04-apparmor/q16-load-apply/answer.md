# Answer Q16. Load a profile and apply it

apparmor_parser -q /root/deny-write
    aa-status | grep k8s-deny-write

Add to the container, using the profile name (not the file name):

    securityContext:
      appArmorProfile: {type: Localhost, localhostProfile: k8s-deny-write}

`kubectl apply -f /root/aa1.yaml`, then `kubectl -n aa1 exec guard -- touch /tmp/x` is denied.
