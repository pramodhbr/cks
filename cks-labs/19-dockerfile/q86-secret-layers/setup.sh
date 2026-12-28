#!/usr/bin/env bash
source "$(dirname "$0")/../../lib.sh"

backup /root/df2/Dockerfile; mkdir -p /root/df2
cat > /root/df2/Dockerfile <<'D'
FROM golang:1.23
ENV API_TOKEN=abc123
COPY . /src
WORKDIR /src
RUN CGO_ENABLED=0 go build -o /app .
CMD ["/app"]
D
echo "Lab Q86 ready. Read question.md"
