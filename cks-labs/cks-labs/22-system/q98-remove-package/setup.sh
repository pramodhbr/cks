#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

apt-get install -y vsftpd >/dev/null
systemctl enable --now vsftpd
echo "Lab Q98 ready. Read question.md"
