#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need cilium
cilium status
echo "Lab Q105 ready. Read question.md"
