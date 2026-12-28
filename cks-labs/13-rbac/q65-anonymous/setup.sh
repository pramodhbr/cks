#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns rb5
kubectl -n rb5 create role anon --verb=list --resource=pods
kubectl -n rb5 create rolebinding anon --role=anon --user=system:anonymous
echo "Lab Q65 ready. Read question.md"
