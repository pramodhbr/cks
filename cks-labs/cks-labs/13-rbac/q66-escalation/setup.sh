#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns rb6
kubectl -n rb6 apply -f - <<'Y'
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata: {name: deployer}
rules:
- {apiGroups: [apps], resources: [deployments], verbs: [get, list, create, update, delete]}
- {apiGroups: [rbac.authorization.k8s.io], resources: [roles, rolebindings], verbs: [create, bind, escalate]}
- {apiGroups: [""], resources: [serviceaccounts], verbs: [impersonate]}
Y
echo "Lab Q66 ready. Read question.md"
