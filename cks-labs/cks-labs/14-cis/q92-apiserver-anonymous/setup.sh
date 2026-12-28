#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

kubectl create clusterrolebinding lab-anon --clusterrole=cluster-admin --user=system:anonymous --dry-run=client -o yaml | kubectl apply -f -
kubectl label clusterrolebinding lab-anon cks-lab=true --overwrite
set_flag $APISERVER --authorization-mode AlwaysAllow
set_flag $APISERVER --enable-admission-plugins AlwaysPullImages
echo "Lab Q92 ready. Read question.md"
