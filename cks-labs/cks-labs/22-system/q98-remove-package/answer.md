# Answer Q98. Disable a service and purge its package

systemctl list-units --type=service --state=running
    ss -lntp | grep :21
    dpkg -S "$(readlink -f /proc/<pid>/exe)"
    systemctl disable --now vsftpd
    apt-get purge -y vsftpd
