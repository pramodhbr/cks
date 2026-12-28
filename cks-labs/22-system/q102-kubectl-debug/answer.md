# Answer Q102. Debug a container with no shell

kubectl -n dbg1 debug -it quiet --image=busybox:1.36 --target=app -- sh
    ps aux
