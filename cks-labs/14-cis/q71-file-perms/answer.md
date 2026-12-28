# Answer Q71. File permissions and ownership

chmod 600 /etc/kubernetes/manifests/*.yaml /etc/kubernetes/admin.conf
    chown root:root /etc/kubernetes/manifests/*.yaml /etc/kubernetes/admin.conf
    stat -c '%a %U:%G %n' /etc/kubernetes/manifests/*
