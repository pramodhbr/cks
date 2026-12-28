#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns rb1
kubectl -n rb1 create sa app
kubectl -n rb1 create role app --verb='*' --resource='*'
kubectl -n rb1 create rolebinding app --role=app --serviceaccount=rb1:app
echo "Lab Q61 ready. Read question.md"
