# Answer Q112. Pin an image by digest

kubectl -n im4 get pod -l app=web -o jsonpath='{.items[0].status.containerStatuses[0].imageID}'
    kubectl -n im4 set image deploy/web nginx=docker.io/library/nginx@sha256:<digest>
