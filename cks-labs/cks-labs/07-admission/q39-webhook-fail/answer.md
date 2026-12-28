# Answer Q39. A webhook blocks all Pods

The error from `kubectl -n ad7 run t --image=nginx` names the webhook.

    kubectl get validatingwebhookconfigurations
    kubectl delete validatingwebhookconfiguration lab-dead-webhook
