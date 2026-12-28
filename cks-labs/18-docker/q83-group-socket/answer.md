# Answer Q83. Remove Docker root-equivalent access

gpasswd -d labdev docker
    # make it persistent: in the docker.socket unit (use a drop-in) set SocketGroup=root
    mkdir -p /etc/systemd/system/docker.socket.d
    printf '[Socket]\nSocketGroup=root\n' > /etc/systemd/system/docker.socket.d/group.conf
    systemctl daemon-reload && systemctl stop docker && systemctl restart docker.socket && systemctl start docker
    stat -c '%U:%G' /var/run/docker.sock; id labdev

Remove that drop-in after practice.
