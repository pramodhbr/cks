# Answer Q54. Generate an SPDX SBOM

bom generate --image registry.k8s.io/pause:3.10 -o /root/pause.spdx
    bom document outline /root/pause.spdx

Add `--format json` for SPDX JSON.
