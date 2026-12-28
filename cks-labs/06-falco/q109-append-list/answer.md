# Answer Q109. Extend a list without copying rules

- list: lab_net_tools
      items: [nc, ncat]

    - list: lab_net_tools
      items: [wget]
      override:
        items: append

    - rule: Network tool in container
      desc: network tool executed
      condition: spawned_process and container and proc.name in (lab_net_tools)
      output: "tool=%proc.name pod=%k8s.pod.name"
      priority: WARNING
