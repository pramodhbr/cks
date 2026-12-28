#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

backup /root/df5/Dockerfile; mkdir -p /root/df5
cat > /root/df5/Dockerfile <<'D'
FROM ubuntu
RUN apt-get update && apt-get install -y sudo curl
ENV DB_PASSWORD=S3cret
COPY app /app
USER root
CMD ["sudo", "/app"]
D
echo "Lab Q118 ready. Read question.md"
