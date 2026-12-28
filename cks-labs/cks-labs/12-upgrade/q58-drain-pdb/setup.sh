#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns up1
kubectl -n up1 create deploy guarded --image=nginx:1.27 --replicas=2
kubectl -n up1 create pdb guarded --selector=app=guarded --min-available=2
kubectl -n up1 run orphan --image=nginx:1.27
echo "Lab Q58 ready. Read question.md"
