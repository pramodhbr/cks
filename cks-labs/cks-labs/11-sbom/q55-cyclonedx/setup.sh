#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need trivy
backup /root/nginx.cdx.json
echo "Lab Q55 ready. Read question.md"
