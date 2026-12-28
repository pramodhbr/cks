# Answer Q30. Write a rule for package managers

- rule: Package manager in container
      desc: apk or apt executed
      condition: spawned_process and container and proc.name in (apk, apt, apt-get)
      output: "%evt.time,%k8s.pod.name,%user.name,%proc.cmdline"
      priority: WARNING

    systemctl stop 'falco*'
    falco -U -M 30 | grep -i 'apk' > /root/fa4.log
    systemctl start falco-modern-bpf   # or your unit name
