# Answer Q29. Change an alert's output format

Copy the whole rule from `/etc/falco/falco_rules.yaml` into `falco_rules.local.yaml`, then change:

    output: "%evt.time,%container.id,%user.name"
    priority: WARNING

    falco -V /etc/falco/falco_rules.yaml -V /etc/falco/falco_rules.local.yaml
    systemctl restart 'falco*'
