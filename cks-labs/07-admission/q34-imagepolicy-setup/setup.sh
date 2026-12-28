#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

D=/etc/kubernetes/admission; mkdir -p $D
for f in config.yaml kubeconfig.yaml; do backup $D/$f; done
cat > $D/config.yaml <<'Y'
apiVersion: apiserver.config.k8s.io/v1
kind: AdmissionConfiguration
plugins:
- name: ImagePolicyWebhook
  configuration:
    imagePolicy:
      kubeConfigFile: /etc/kubernetes/admission/kubeconfig.yaml
      allowTTL: 50
      denyTTL: 50
      retryBackoff: 500
      defaultAllow: true
Y
cat > $D/kubeconfig.yaml <<'Y'
apiVersion: v1
kind: Config
clusters:
- name: bouncer
  cluster: {certificate-authority: /etc/kubernetes/pki/ca.crt, server: CHANGE_ME}
users:
- name: api
  user: {client-certificate: /etc/kubernetes/pki/apiserver-kubelet-client.crt, client-key: /etc/kubernetes/pki/apiserver-kubelet-client.key}
contexts:
- name: c
  context: {cluster: bouncer, user: api}
current-context: c
Y
backup $APISERVER
echo "Lab Q34 ready. Read question.md"
