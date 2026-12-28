#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns up3
kubectl cordon "$NODE"
kubectl -n up3 create deploy web --image=nginx:1.27
kubectl -n up3 patch deploy web -p "{\"spec\":{\"template\":{\"spec\":{\"nodeSelector\":{\"kubernetes.io/hostname\":\"$NODE\"}}}}}"
echo "Lab Q60 ready. Read question.md"
