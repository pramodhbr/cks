# Answer Q97. Close an unexpected port

ss -lntp | grep 4444
    ls -l /proc/<pid>/exe
    systemctl status <pid>
    systemctl disable --now sysupd
    rm /usr/local/bin/sysupd /etc/systemd/system/sysupd.service
    systemctl daemon-reload
