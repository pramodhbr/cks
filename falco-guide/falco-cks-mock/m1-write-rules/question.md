# Task 1: write three rules (7 minutes)
Save them in /etc/falco/rules.d/lab-mock.yaml. Each output must start with the tag shown and include the pod name.
1. MOCK-PROC: the process `id` starts in a container.
2. MOCK-FILE: a file under /etc is opened for writing in a container.
3. MOCK-NET: pod `web` makes an outbound connection.
Use the docs only for field names.
