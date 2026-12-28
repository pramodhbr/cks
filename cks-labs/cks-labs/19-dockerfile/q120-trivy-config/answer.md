# Answer Q120. Scan configuration files with Trivy

trivy config --severity HIGH,CRITICAL /root/df6

Set a non-root `USER`, pin image tags, remove `privileged`, and add the securityContext settings each finding asks for (for example a read-only root filesystem). Rescan until clean.
