# Answer Q31. Falco will not start

falco -V /etc/falco/falco_rules.yaml -V /etc/falco/falco_rules.local.yaml

`proc.nam` is not a field; use `proc.name`. Field list: `falco --list`. Restart the service.
