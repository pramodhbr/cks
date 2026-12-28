# Answer Q35. API server is down: bad flag

crictl ps -a | grep apiserver
    tail -n 20 /var/log/pods/kube-system_kube-apiserver*/kube-apiserver/*.log
    journalctl -u kubelet | grep -i apiserver | tail

The log names an unknown plugin. Set `--enable-admission-plugins=NodeRestriction` and wait about a minute.
