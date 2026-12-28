# Answer Q72. etcd data directory

id etcd || useradd -r -s /sbin/nologin etcd
    chown etcd:etcd /var/lib/etcd && chmod 700 /var/lib/etcd

The etcd static Pod runs as root by default, so it keeps working.
