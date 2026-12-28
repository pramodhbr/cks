#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

need docker
F=/etc/systemd/system/docker.service.d/zz-lab.conf; backup $F; mkdir -p $(dirname $F)
printf '[Service]\nExecStart=\nExecStart=/usr/bin/dockerd -H fd:// -H tcp://127.0.0.1:2375 --containerd=/run/containerd/containerd.sock\n' > $F
systemctl daemon-reload; systemctl restart docker
echo "Lab Q84 ready. Read question.md"
