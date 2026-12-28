# Answer Q79. Find the process using a forbidden syscall

Get each container PID as in the previous lab, then `timeout 10 strace -f -e trace=kill -p $PID`. `kill` is a shell builtin here, so the call comes from `sh`. Scale the matching Deployment to 0.
