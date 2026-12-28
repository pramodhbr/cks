# Answer Q99. Block a kernel module

modprobe -r sctp
    printf 'blacklist sctp\ninstall sctp /bin/false\n' > /etc/modprobe.d/lab-blacklist.conf
    modprobe sctp; lsmod | grep sctp
