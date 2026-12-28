# Answer Q100. Block a port with a host firewall

Allow SSH first, then enable.

    ufw allow 22/tcp
    ufw deny 8888/tcp
    ufw enable
    ufw status numbered
