#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

set_flag $APISERVER --enable-admission-plugins AlwaysPullImages
echo "Lab Q33 ready. Read question.md"
