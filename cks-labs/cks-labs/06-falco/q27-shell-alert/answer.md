# Answer Q27. Catch a shell in a container

kubectl -n fa1 exec -it target -- sh
    journalctl -u 'falco*' --since -5m | grep -i shell > /root/fa1.log

The default shell rule needs a terminal, so use `-it`.
