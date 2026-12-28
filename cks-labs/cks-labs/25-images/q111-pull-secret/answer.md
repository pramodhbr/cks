# Answer Q111. Use a private registry credential

kubectl -n im3 create secret docker-registry regcred --docker-server=registry.example.com --docker-username=dev --docker-password=lab123
    kubectl -n im3 patch sa default -p '{"imagePullSecrets":[{"name":"regcred"}]}'
