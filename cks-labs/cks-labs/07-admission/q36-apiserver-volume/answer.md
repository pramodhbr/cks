# Answer Q36. API server is down: missing file

The log shows the file cannot be read. No such config is needed here, so delete the `--admission-control-config-file` line. In a real task, check the path, `volumeMounts` and `volumes`.
