# Answer Q38. Restrict image registries with ValidatingAdmissionPolicy

apiVersion: admissionregistration.k8s.io/v1
    kind: ValidatingAdmissionPolicy
    metadata: {name: registry, labels: {cks-lab: "true"}}
    spec:
      failurePolicy: Fail
      matchConstraints:
        resourceRules:
        - {apiGroups: [""], apiVersions: [v1], operations: [CREATE, UPDATE], resources: [pods]}
      validations:
      - expression: "object.spec.containers.all(c, c.image.startsWith('registry.k8s.io/'))"
        message: registry not allowed
    ---
    apiVersion: admissionregistration.k8s.io/v1
    kind: ValidatingAdmissionPolicyBinding
    metadata: {name: registry, labels: {cks-lab: "true"}}
    spec:
      policyName: registry
      validationActions: [Deny]
      matchResources:
        namespaceSelector: {matchLabels: {kubernetes.io/metadata.name: ad6}}

A full policy also checks init and ephemeral containers.
