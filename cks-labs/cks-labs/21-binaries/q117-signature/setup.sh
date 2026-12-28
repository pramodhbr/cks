#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need cosign crictl jq curl
mkdir -p /root/binlab
echo "Lab Q117 ready. Read question.md"
