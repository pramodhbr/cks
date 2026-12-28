# Q82. Move a Secret from env to a volume

Pod `app` in `en3` exposes a password as an environment variable. Mount it read-only at `/etc/creds` instead.
