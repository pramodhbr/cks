# Answer Q75. Force HTTP to HTTPS

kubectl -n tl2 annotate ingress web nginx.ingress.kubernetes.io/ssl-redirect=true --overwrite

Test with `curl -sI -H 'Host: app.local' http://<node-ip>:<http-nodeport>` and expect 308.
