#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need trivy
backup /root/df6/Dockerfile; backup /root/df6/pod.yaml; mkdir -p /root/df6
printf 'FROM alpine:latest\nUSER root\nCMD ["sleep","1d"]\n' > /root/df6/Dockerfile
printf 'apiVersion: v1\nkind: Pod\nmetadata: {name: p}\nspec:\n  containers:\n  - {name: c, image: nginx:latest, securityContext: {privileged: true}}\n' > /root/df6/pod.yaml
echo "Lab Q120 ready. Read question.md"
