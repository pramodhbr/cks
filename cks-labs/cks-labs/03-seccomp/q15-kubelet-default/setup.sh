#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns sec4
backup $KUBELET
sed -i '/^seccompDefault:/d' $KUBELET
echo "Lab Q15 ready. Read question.md"
