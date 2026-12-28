#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need trivy
backup /root/nginx121.json; backup /root/vulns.txt
echo "Lab Q57 ready. Read question.md"
