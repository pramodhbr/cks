#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns rb2
kubectl -n rb2 create sa reader
kubectl create clusterrole lab-secret-read --verb=get,list --resource=secrets
kubectl create clusterrolebinding lab-secret-read --clusterrole=lab-secret-read --serviceaccount=rb2:reader
kubectl label clusterrole/lab-secret-read clusterrolebinding/lab-secret-read cks-lab=true
echo "Lab Q62 ready. Read question.md"
