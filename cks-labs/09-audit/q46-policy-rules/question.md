# Q46. Write a layered audit policy

Write `/root/audit-policy.yaml`: Secrets and ConfigMaps at Metadata; Pods in `au2` at RequestResponse; nothing for `get/list/watch` by `system:kube-proxy`; everything else at Request. Omit the RequestReceived stage.
