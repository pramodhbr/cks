# Q118. Remove sudo and a password from an image

Fix `/root/df5/Dockerfile`: pin `ubuntu:24.04`, do not install `sudo`, keep no password in `ENV`, and run as `appuser` with UID 10001.
