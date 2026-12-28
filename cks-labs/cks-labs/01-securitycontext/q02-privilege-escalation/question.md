# Q2. Disable privilege escalation

In `sc2`, harden Deployment `api` so that no container can gain more privileges than its parent. Verify with `grep NoNewPrivs /proc/1/status` inside each container.
