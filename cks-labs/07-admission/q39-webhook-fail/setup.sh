#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns ad7
kubectl apply -f - <<'Y'
apiVersion: admissionregistration.k8s.io/v1
kind: ValidatingWebhookConfiguration
metadata: {name: lab-dead-webhook}
webhooks:
- name: dead.lab.local
  admissionReviewVersions: [v1]
  sideEffects: None
  failurePolicy: Fail
  namespaceSelector: {matchLabels: {kubernetes.io/metadata.name: ad7}}
  clientConfig: {service: {name: nothing, namespace: ad7, path: /v}}
  rules: [{apiGroups: [""], apiVersions: [v1], operations: [CREATE], resources: [pods]}]
Y
echo "Lab Q39 ready. Read question.md"
