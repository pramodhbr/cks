# Answer Q68. Controller manager and scheduler

In both manifests set `--profiling=false` and `--bind-address=127.0.0.1`. Check: `ss -lntp | grep -E '10257|10259'`.
