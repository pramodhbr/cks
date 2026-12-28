#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns rb3
kubectl -n rb3 create sa viewer
kubectl -n rb3 create role view-only --verb=get,list --resource=pods
kubectl -n rb3 create rolebinding view-only --role=view-only --serviceaccount=rb3:viewer
kubectl -n rb3 create role helper --verb=delete --resource=pods
kubectl -n rb3 create rolebinding ops-helper --role=helper --group=system:serviceaccounts:rb3
echo "Lab Q63 ready. Read question.md"
