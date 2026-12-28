#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need python3 systemctl
backup /usr/local/bin/sysupd; backup /etc/systemd/system/sysupd.service
cp "$(readlink -f "$(command -v python3)")" /usr/local/bin/sysupd
printf '[Service]\nExecStart=/usr/local/bin/sysupd -m http.server 4444 --bind 127.0.0.1\n[Install]\nWantedBy=multi-user.target\n' > /etc/systemd/system/sysupd.service
systemctl daemon-reload; systemctl enable --now sysupd
echo "Lab Q97 ready. Read question.md"
