# Answer Q84. Close the Docker TCP listener

ss -lntp | grep 2375
    systemctl cat docker
    # remove "-H tcp://..." from the drop-in (also check /etc/docker/daemon.json "hosts")
    systemctl daemon-reload && systemctl restart docker
