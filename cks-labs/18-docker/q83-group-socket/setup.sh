#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need docker
if ! id labdev >/dev/null 2>&1; then useradd -m labdev; touch $BK/labuser; fi
usermod -aG docker labdev
stat -c '%a %U:%G %n' /var/run/docker.sock >> $BK/modes
echo "Lab Q83 ready. Read question.md"
