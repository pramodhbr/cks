# Answer Q57. Scan an SBOM for vulnerabilities

trivy image --format spdx-json -o /root/nginx121.json nginx:1.21
    trivy sbom --severity HIGH,CRITICAL /root/nginx121.json > /root/vulns.txt
