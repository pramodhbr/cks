#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

set_flag $KCM --profiling true
set_flag $KCM --bind-address 0.0.0.0
set_flag $SCHED --profiling true
set_flag $SCHED --bind-address 0.0.0.0
echo "Lab Q68 ready. Read question.md"
