# Answer Q78. Trace a container process

ID=$(crictl ps --name '^c$' --label io.kubernetes.pod.namespace=sy1 -q)
    PID=$(crictl inspect $ID | jq .info.pid)
    timeout 10 strace -f -c -p $PID -o /root/syscalls.txt
