# Answer Q55. Generate a CycloneDX SBOM

`bom` produces SPDX only, so use trivy or syft.

    trivy image --format cyclonedx -o /root/nginx.cdx.json nginx:1.27
    # or: syft nginx:1.27 -o cyclonedx-json=/root/nginx.cdx.json
