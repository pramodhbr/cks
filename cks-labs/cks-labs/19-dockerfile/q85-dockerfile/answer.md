# Answer Q85. Fix two Dockerfile security problems

`FROM ubuntu:24.04` (pinned) and `USER 65535`. A real nginx image also needs a high port and writable paths to run as non-root.
