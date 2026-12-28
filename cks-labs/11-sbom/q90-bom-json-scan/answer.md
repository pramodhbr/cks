# Answer Q90. SPDX-JSON SBOM and image scanning

for v in 1.19 1.21 1.27; do echo "== $v"; trivy image -q --severity CRITICAL nginx:$v | grep -E "Total"; done
    bom generate --image nginx:<worst> --format json -o /root/worst.spdx.json
    trivy sbom /root/worst.spdx.json
    kubectl -n sb5 scale deploy <name> --replicas=0

Results change as the vulnerability database updates, so trust the scan output.
