#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

ns im1
mk() { printf 'apiVersion: v1\nkind: Pod\nmetadata: {name: %s}\nspec:\n  containers:\n  - {name: c, image: "busybox:1.36", command: ["sleep","1d"], securityContext: %s}\n%s' "$1" "$2" "$3" | kubectl -n im1 apply -f -; }
mk solid '{readOnlyRootFilesystem: true}' ''
mk writable '{readOnlyRootFilesystem: false}' ''
mk root-priv '{readOnlyRootFilesystem: true, privileged: true}' ''
mk scratch '{readOnlyRootFilesystem: true}' '  volumes: [{name: t, emptyDir: {}}]
'
echo "Lab Q88 ready. Read question.md"
