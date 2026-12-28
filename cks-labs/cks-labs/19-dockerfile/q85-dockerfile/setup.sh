#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

backup /root/df/Dockerfile; mkdir -p /root/df
cat > /root/df/Dockerfile <<'D'
FROM ubuntu:latest
RUN apt-get update && apt-get install -y --no-install-recommends nginx
COPY index.html /var/www/html/
USER root
CMD ["nginx", "-g", "daemon off;"]
D
echo "Lab Q85 ready. Read question.md"
