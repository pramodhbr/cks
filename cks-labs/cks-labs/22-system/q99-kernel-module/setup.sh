#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

backup /etc/modprobe.d/lab-blacklist.conf
modprobe sctp
echo "Lab Q99 ready. Read question.md"
