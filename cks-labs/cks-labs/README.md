# CKS break-fix labs

## How to use
Run on the control-plane node of a **disposable** kubeadm cluster (Killercoda CKS playground or your own lab), as root. Never on a shared or work cluster: many labs break the API server or kubelet on purpose.

    sudo -i
    cd cks-labs
    ./01-securitycontext/q01-*/setup.sh   # break or prepare
    cat 01-securitycontext/q01-*/question.md
    # solve, then compare with answer.md
    ./reset.sh                            # restore before the next host-level lab

## Requirements
- Kubernetes 1.30 or later with containerd.
- A CNI that enforces NetworkPolicy (Calico or Cilium). CiliumNetworkPolicy labs need Cilium.
- Extra tools for some topics: Falco, Istio (istioctl), bom, trivy, syft, kube-bench, etcdctl, strace, ingress-nginx. Scripts stop if a required command is missing.
- Pods must be schedulable on the node you run from for the node-level labs.

## Note
The scripts were syntax-checked, not run against a live cluster. Versions of Falco, kube-bench, Istio and Kubernetes differ, so check IDs and paths on your setup.

## Questions

### 01-securitycontext
- [Q1. Pod stuck because it must not run as root](01-securitycontext/q01-nonroot-error/question.md)
- [Q2. Disable privilege escalation](01-securitycontext/q02-privilege-escalation/question.md)
- [Q3. Drop all capabilities, add one](01-securitycontext/q03-capabilities/question.md)
- [Q4. Read-only root filesystem breaks the app](01-securitycontext/q04-readonly-rootfs/question.md)
- [Q5. Container setting overrides pod setting](01-securitycontext/q05-pod-vs-container/question.md)
- [Q6. Find and remove risky workloads](01-securitycontext/q06-privileged-hunt/question.md)

### 02-pss
- [Q7. Deployment blocked by restricted](02-pss/q07-restricted-enforce/question.md)
- [Q8. Enforce baseline, warn restricted](02-pss/q08-label-namespace/question.md)
- [Q9. hostPath rejected by baseline](02-pss/q09-baseline-hostpath/question.md)
- [Q10. Someone relaxed the policy](02-pss/q10-weakened-namespace/question.md)
- [Q11. Read the API server error](02-pss/q11-save-error/question.md)

### 03-seccomp
- [Q12. Apply RuntimeDefault](03-seccomp/q12-runtime-default/question.md)
- [Q13. Localhost profile not found](03-seccomp/q13-missing-profile/question.md)
- [Q14. Profile blocks a needed syscall](03-seccomp/q14-blocked-syscall/question.md)
- [Q15. Default seccomp for the whole node](03-seccomp/q15-kubelet-default/question.md)

### 04-apparmor
- [Q16. Load a profile and apply it](04-apparmor/q16-load-apply/question.md)
- [Q17. Pod references the wrong profile](04-apparmor/q17-wrong-name/question.md)
- [Q18. Profile is too strict](04-apparmor/q18-fix-profile/question.md)

### 05-networkpolicy
- [Q19. Default deny ingress](05-networkpolicy/q19-default-deny-ingress/question.md)
- [Q20. Default deny egress but keep DNS](05-networkpolicy/q20-deny-egress-dns/question.md)
- [Q21. Selector AND versus OR mistake](05-networkpolicy/q21-and-vs-or/question.md)
- [Q22. Troubleshoot blocked traffic](05-networkpolicy/q22-broken-app/question.md)
- [Q23. Block the cloud metadata endpoint](05-networkpolicy/q23-metadata-block/question.md)
- [Q24. Allow only one namespace](05-networkpolicy/q24-cross-namespace/question.md)
- [Q25. Cilium HTTP rule](05-networkpolicy/q25-cilium-l7/question.md)
- [Q26. Cilium explicit deny](05-networkpolicy/q26-cilium-deny/question.md)
- [Q104. Deny one egress port with Cilium](05-networkpolicy/q104-cilium-port-deny/question.md)
- [Q105. Encrypt Pod traffic with WireGuard](05-networkpolicy/q105-wireguard/question.md)

### 06-falco
- [Q27. Catch a shell in a container](06-falco/q27-shell-alert/question.md)
- [Q28. Identify the noisy Pod](06-falco/q28-sensitive-read/question.md)
- [Q29. Change an alert's output format](06-falco/q29-output-format/question.md)
- [Q30. Write a rule for package managers](06-falco/q30-custom-rule/question.md)
- [Q31. Falco will not start](06-falco/q31-broken-rules/question.md)
- [Q32. Find the process opening /dev/mem](06-falco/q32-dev-mem/question.md)
- [Q108. Override output and log to a file](06-falco/q108-file-output/question.md)
- [Q109. Extend a list without copying rules](06-falco/q109-append-list/question.md)

### 07-admission
- [Q33. NodeRestriction is missing](07-admission/q33-noderestriction/question.md)
- [Q34. Enable ImagePolicyWebhook](07-admission/q34-imagepolicy-setup/question.md)
- [Q35. API server is down: bad flag](07-admission/q35-apiserver-flag/question.md)
- [Q36. API server is down: missing file](07-admission/q36-apiserver-volume/question.md)
- [Q37. LimitRanger default limits](07-admission/q37-limitrange/question.md)
- [Q38. Restrict image registries with ValidatingAdmissionPolicy](07-admission/q38-vap-registry/question.md)
- [Q39. A webhook blocks all Pods](07-admission/q39-webhook-fail/question.md)

### 08-istio
- [Q40. Enable sidecar injection](08-istio/q40-inject-sidecar/question.md)
- [Q41. Enforce STRICT mTLS](08-istio/q41-strict-mtls/question.md)
- [Q42. A workload override weakens mTLS](08-istio/q42-permissive-override/question.md)
- [Q43. L4 AuthorizationPolicy](08-istio/q43-authz-l4/question.md)
- [Q44. L7 AuthorizationPolicy](08-istio/q44-authz-l7/question.md)

### 09-audit
- [Q45. Enable auditing](09-audit/q45-enable/question.md)
- [Q46. Write a layered audit policy](09-audit/q46-policy-rules/question.md)
- [Q47. Audit policy breaks the API server](09-audit/q47-broken-policy/question.md)
- [Q48. Find who deleted a Secret](09-audit/q48-investigate/question.md)
- [Q49. Audit flags without mounts](09-audit/q49-missing-mount/question.md)

### 10-csr
- [Q50. Issue a client certificate](10-csr/q50-create-user/question.md)
- [Q51. Review pending CSRs](10-csr/q51-deny-suspicious/question.md)
- [Q52. Delegate certificate approval](10-csr/q52-csr-rbac/question.md)
- [Q53. Build a kubeconfig from a certificate](10-csr/q53-kubeconfig/question.md)

### 11-sbom
- [Q54. Generate an SPDX SBOM](11-sbom/q54-bom-spdx/question.md)
- [Q55. Generate a CycloneDX SBOM](11-sbom/q55-cyclonedx/question.md)
- [Q56. Find the image with a given package](11-sbom/q56-find-package/question.md)
- [Q57. Scan an SBOM for vulnerabilities](11-sbom/q57-scan-sbom/question.md)
- [Q90. SPDX-JSON SBOM and image scanning](11-sbom/q90-bom-json-scan/question.md)
- [Q106. Remove one container by package version](11-sbom/q106-multi-container/question.md)

### 12-upgrade
- [Q58. Drain blocked by a PodDisruptionBudget](12-upgrade/q58-drain-pdb/question.md)
- [Q59. Upgrade a worker node](12-upgrade/q59-worker/question.md)
- [Q60. Pods Pending after maintenance](12-upgrade/q60-stuck-cordon/question.md)
- [Q114. Upgrade the control plane node](12-upgrade/q114-control-plane/question.md)

### 13-rbac
- [Q61. Reduce an over-broad Role](13-rbac/q61-trim-role/question.md)
- [Q62. Remove cluster-wide access](13-rbac/q62-clusterrolebinding/question.md)
- [Q63. Find the hidden grant](13-rbac/q63-aggregate-find/question.md)
- [Q64. Stop token automounting](13-rbac/q64-token-automount/question.md)
- [Q65. Anonymous users have access](13-rbac/q65-anonymous/question.md)
- [Q66. Remove escalation verbs](13-rbac/q66-escalation/question.md)
- [Q91. Disable automount on the ServiceAccount](13-rbac/q91-sa-automount/question.md)
- [Q96. Short-lived projected token](13-rbac/q96-projected-token/question.md)
- [Q115. Remove long-lived token Secrets](13-rbac/q115-long-lived-token/question.md)

### 14-cis
- [Q67. Fix API server findings](14-cis/q67-apiserver-profiling/question.md)
- [Q68. Controller manager and scheduler](14-cis/q68-controller-scheduler/question.md)
- [Q69. Harden kubelet authentication](14-cis/q69-kubelet-auth/question.md)
- [Q70. etcd does not require client certificates](14-cis/q70-etcd-auth/question.md)
- [Q71. File permissions and ownership](14-cis/q71-file-perms/question.md)
- [Q72. etcd data directory](14-cis/q72-etcd-datadir/question.md)
- [Q73. Kubelet read-only port](14-cis/q73-kubelet-readonly/question.md)
- [Q92. Harden an open API server](14-cis/q92-apiserver-anonymous/question.md)
- [Q93. Disable anonymous authentication](14-cis/q93-anonymous-flag/question.md)
- [Q116. Take the API server off a NodePort](14-cis/q116-api-exposure/question.md)
- [Q119. Disable etcd auto TLS](14-cis/q119-etcd-auto-tls/question.md)

### 15-tls
- [Q74. TLS secret and Ingress](15-tls/q74-secret-ingress/question.md)
- [Q75. Force HTTP to HTTPS](15-tls/q75-redirect/question.md)
- [Q76. Wrong certificate served](15-tls/q76-wrong-secret/question.md)
- [Q77. Ingress host mismatch](15-tls/q77-expired-host/question.md)
- [Q94. Deployment waiting for a TLS Secret](15-tls/q94-missing-secret/question.md)

### 16-syscalls
- [Q78. Trace a container process](16-syscalls/q78-strace/question.md)
- [Q79. Find the process using a forbidden syscall](16-syscalls/q79-suspicious/question.md)

### 17-secrets
- [Q80. Encrypt Secrets at rest](17-secrets/q80-enable-encryption/question.md)
- [Q81. Read a Secret straight from etcd](17-secrets/q81-read-etcd/question.md)
- [Q82. Move a Secret from env to a volume](17-secrets/q82-env-to-volume/question.md)

### 18-docker
- [Q83. Remove Docker root-equivalent access](18-docker/q83-group-socket/question.md)
- [Q84. Close the Docker TCP listener](18-docker/q84-tcp-socket/question.md)

### 19-dockerfile
- [Q85. Fix two Dockerfile security problems](19-dockerfile/q85-dockerfile/question.md)
- [Q86. Remove a secret baked into the image](19-dockerfile/q86-secret-layers/question.md)
- [Q87. Fix two Deployment security problems](19-dockerfile/q87-manifest/question.md)
- [Q107. Kubesec and KubeLinter](19-dockerfile/q107-static-analysis/question.md)
- [Q118. Remove sudo and a password from an image](19-dockerfile/q118-sudo-password/question.md)
- [Q120. Scan configuration files with Trivy](19-dockerfile/q120-trivy-config/question.md)

### 20-immutability
- [Q88. Delete Pods that are not immutable](20-immutability/q88-find-mutable/question.md)
- [Q89. Make nginx immutable and keep it running](20-immutability/q89-nginx-readonly/question.md)

### 21-binaries
- [Q95. Verify platform binaries](21-binaries/q95-verify/question.md)
- [Q117. Verify a running binary and a signature](21-binaries/q117-signature/question.md)

### 22-system
- [Q97. Close an unexpected port](22-system/q97-open-port/question.md)
- [Q98. Disable a service and purge its package](22-system/q98-remove-package/question.md)
- [Q99. Block a kernel module](22-system/q99-kernel-module/question.md)
- [Q100. Block a port with a host firewall](22-system/q100-ufw/question.md)
- [Q101. Trace a host port back to a Pod](22-system/q101-host-process/question.md)
- [Q102. Debug a container with no shell](22-system/q102-kubectl-debug/question.md)

### 23-sandbox
- [Q103. Run a Pod in a gVisor sandbox](23-sandbox/q103-gvisor/question.md)

### 24-tenancy
- [Q110. Isolate a tenant](24-tenancy/q110-quota/question.md)

### 25-images
- [Q111. Use a private registry credential](25-images/q111-pull-secret/question.md)
- [Q112. Pin an image by digest](25-images/q112-digest/question.md)
- [Q113. Sign and verify an image](25-images/q113-cosign/question.md)
