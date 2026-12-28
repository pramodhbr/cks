# Answer Q118. Remove sudo and a password from an image

FROM ubuntu:24.04
    RUN apt-get update && apt-get install -y --no-install-recommends curl \
        && rm -rf /var/lib/apt/lists/* && useradd -u 10001 appuser
    COPY app /app
    USER appuser
    CMD ["/app"]

Pass the password at runtime from a Secret.
