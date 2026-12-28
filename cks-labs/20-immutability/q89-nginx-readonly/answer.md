# Answer Q89. Make nginx immutable and keep it running

Set `readOnlyRootFilesystem: true`, then mount emptyDir volumes at `/var/cache/nginx` and `/var/run`. Check the logs for any other path that needs writes.
