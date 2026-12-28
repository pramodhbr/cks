# Falco CKS labs: answers

## Lab 01: Find how Falco is installed

```bash
mkdir -p /opt/cks/01
{ echo "unit=$UNIT"; falco --version; sed -n '/^rules_files:/,/^[a-z_]*:/p' /etc/falco/falco.yaml; } > /opt/cks/01/info.txt
cat /opt/cks/01/info.txt
```

Start every exam Falco task this way. `systemctl list-units 'falco*'` shows the unit name.

## Lab 02: Identify the pod behind an alert

```bash
mkdir -p /opt/cks/02
journalctl -u $UNIT --since '2 min ago' --no-pager | grep /etc/shadow | tail -3
echo 'falco-lab/web-b' > /opt/cks/02/pod.txt
```

Alert comes from the default rule `Read sensitive file untrusted`.

## Lab 03: Detect /dev/mem access and scale to zero

```bash
cat > $RULES_D/lab-03.yaml << 'EOF'
- rule: Lab dev mem access
  desc: Lab dev mem access
  condition: >
    evt.type in (open, openat, openat2) and fd.name=/dev/mem and container
  output: "devmem pod=%k8s.pod.name ns=%k8s.ns.name container=%container.id proc=%proc.name"
  priority: WARNING
EOF
validate $RULES_D/lab-03.yaml
restart_falco
sleep 20
journalctl -u $UNIT --since '20 sec ago' --no-pager | grep devmem
kubectl -n $NS scale deploy nvidia ollama --replicas=0
```

No default rule covers this. Pod name minus the last two suffixes gives the Deployment.

## Lab 04: Change the output format of an existing rule

```bash
cat > $RULES_D/lab-04-override.yaml << 'EOF'
- rule: Lab package manager in container
  output: "%evt.time,%container.id,%container.name,%user.name"
  override:
    output: replace
EOF
validate $RULES_D/lab-04-override.yaml
restart_falco
```

Falco 0.3x/0.4x may append extra container and k8s fields after your output (append_output in falco.yaml). Read what the task demands.

## Lab 05: Modify a default rule: output and priority

```bash
cat > $RULES_D/lab-05.yaml << 'EOF'
- rule: Terminal shell in container
  output: "%evt.time,%user.name,%proc.name,%container.id"
  priority: CRITICAL
  override:
    output: replace
    priority: replace
EOF
validate $RULES_D/lab-05.yaml
restart_falco
echo 'Now: kubectl -n falco-lab exec -it shelly -- bash'
```

This rule needs a TTY, so `exec -it` is required. Never edit falco_rules.yaml.

## Lab 06: Capture alerts for a fixed duration

```bash
mkdir -p /opt/cks/06
timeout 45 falco -M 30 -U | grep /etc/shadow > /opt/cks/06/falco.log || true
wc -l /opt/cks/06/falco.log
```

`-M` stops after N seconds, `-U` disables output buffering.

## Lab 07: Custom rule scoped to a namespace

```bash
cat > $RULES_D/lab-07.yaml << 'EOF'
- rule: Lab shell in payments
  desc: Lab shell in payments
  condition: >
    spawned_process and container and shell_procs and k8s.ns.name=payments
  output: "lab07 pod=%k8s.pod.name ns=%k8s.ns.name cmd=%proc.cmdline"
  priority: WARNING
EOF
validate $RULES_D/lab-07.yaml
restart_falco
sleep 20
journalctl -u $UNIT --since '20 sec ago' --no-pager | grep 'lab07' | tail -5
```

`shell_procs` is a default macro.

## Lab 08: Match on image and file

```bash
cat > $RULES_D/lab-08.yaml << 'EOF'
- rule: Lab shadow read in nginx
  desc: Lab shadow read in nginx
  condition: >
    open_read and container and fd.name=/etc/shadow and container.image.repository endswith nginx
  output: "lab08 pod=%k8s.pod.name ns=%k8s.ns.name image=%container.image.repository file=%fd.name"
  priority: WARNING
EOF
validate $RULES_D/lab-08.yaml
restart_falco
sleep 20
journalctl -u $UNIT --since '20 sec ago' --no-pager | grep 'lab08' | tail -5
```

The default rule also matches, so both show only with `rule_matching: all` (the labs set it). See lab 26.

## Lab 09: Detect writes below /etc

```bash
cat > $RULES_D/lab-09.yaml << 'EOF'
- rule: Lab write below etc
  desc: Lab write below etc
  condition: >
    open_write and container and fd.name startswith /etc/
  output: "lab09 pod=%k8s.pod.name ns=%k8s.ns.name file=%fd.name proc=%proc.name"
  priority: ERROR
EOF
validate $RULES_D/lab-09.yaml
restart_falco
sleep 20
journalctl -u $UNIT --since '20 sec ago' --no-pager | grep 'lab09' | tail -5
```

Use `startswith /etc/` with the trailing slash.

## Lab 10: Detect changes to binary directories

```bash
cat > $RULES_D/lab-10.yaml << 'EOF'
- rule: Lab write below binary dir
  desc: Lab write below binary dir
  condition: >
    open_write and container and (fd.name startswith /bin/ or fd.name startswith /sbin/ or fd.name startswith /usr/bin/ or fd.name startswith /usr/sbin/)
  output: "lab10 pod=%k8s.pod.name ns=%k8s.ns.name file=%fd.name"
  priority: ERROR
EOF
validate $RULES_D/lab-10.yaml
restart_falco
sleep 20
journalctl -u $UNIT --since '20 sec ago' --no-pager | grep 'lab10' | tail -5
```

`fd.directory in (...)` matches only direct children.

## Lab 11: Rule for specific pods only

```bash
cat > $RULES_D/lab-11.yaml << 'EOF'
- rule: Lab process in db pods
  desc: Lab process in db pods
  condition: >
    spawned_process and container and k8s.pod.name startswith db-
  output: "lab11 pod=%k8s.pod.name ns=%k8s.ns.name cmd=%proc.cmdline"
  priority: WARNING
EOF
validate $RULES_D/lab-11.yaml
restart_falco
sleep 20
journalctl -u $UNIT --since '20 sec ago' --no-pager | grep 'lab11' | tail -5
```

For labels use `k8s.pod.label[app]`; check `falco --list` for your version.

## Lab 12: Detect outbound connections from a pod

```bash
cat > $RULES_D/lab-12.yaml << 'EOF'
- rule: Lab outbound from frontend
  desc: Lab outbound from frontend
  condition: >
    outbound and container and k8s.pod.name=frontend
  output: "lab12 pod=%k8s.pod.name ns=%k8s.ns.name conn=%fd.name proc=%proc.name"
  priority: WARNING
EOF
validate $RULES_D/lab-12.yaml
restart_falco
sleep 20
journalctl -u $UNIT --since '20 sec ago' --no-pager | grep 'lab12' | tail -5
```

`outbound` is a default macro. DNS lookups also appear.

## Lab 13: Detect netcat and similar tools

```bash
cat > $RULES_D/lab-13.yaml << 'EOF'
- rule: Lab network tool launched
  desc: Lab network tool launched
  condition: >
    spawned_process and container and proc.name in (nc, ncat, socat)
  output: "lab13 pod=%k8s.pod.name ns=%k8s.ns.name cmd=%proc.cmdline"
  priority: WARNING
EOF
validate $RULES_D/lab-13.yaml
restart_falco
sleep 20
journalctl -u $UNIT --since '20 sec ago' --no-pager | grep 'lab13' | tail -5
```

This is harmless traffic to the API service.

## Lab 14: Detect a crypto miner with a list

```bash
cat > $RULES_D/lab-14.yaml << 'EOF'
- list: lab_miners
  items: [xmrig, minerd]

- rule: Lab crypto miner
  desc: Lab crypto miner
  condition: >
    spawned_process and container and proc.name in (lab_miners)
  output: "lab14 pod=%k8s.pod.name ns=%k8s.ns.name exe=%proc.exepath"
  priority: CRITICAL
EOF
validate $RULES_D/lab-14.yaml
restart_falco
sleep 20
journalctl -u $UNIT --since '20 sec ago' --no-pager | grep lab14 | tail -3
kubectl -n $NS scale deploy analytics --replicas=0
```

The miner is a renamed copy of sleep.

## Lab 15: Detect ServiceAccount token reads

```bash
cat > $RULES_D/lab-15.yaml << 'EOF'
- rule: Lab SA token read
  desc: Lab SA token read
  condition: >
    open_read and container and fd.name contains serviceaccount and fd.name endswith token and proc.name=cat
  output: "lab15 pod=%k8s.pod.name ns=%k8s.ns.name file=%fd.name"
  priority: WARNING
EOF
validate $RULES_D/lab-15.yaml
restart_falco
sleep 20
journalctl -u $UNIT --since '20 sec ago' --no-pager | grep 'lab15' | tail -5
```

The path resolves through symlinks, so avoid an exact match. Fix for the pod: automountServiceAccountToken: false.

## Lab 16: Reduce noise by appending to a condition

```bash
cat > $RULES_D/lab-16-override.yaml << 'EOF'
- rule: Lab temp file write
  condition: and not k8s.pod.name=logger
  override:
    condition: append
EOF
validate $RULES_D/lab-16-override.yaml
restart_falco
```

If the original condition contains `or`, parentheses matter.

## Lab 17: Add an exception to a rule

```bash
cat > $RULES_D/lab-17.yaml << 'EOF'
- rule: Read sensitive file untrusted
  exceptions:
    - name: lab_backup
      fields: [k8s.ns.name, k8s.pod.name]
      comps: [=, =]
      values:
        - [falco-lab, backup-agent]
  override:
    exceptions: append
EOF
validate $RULES_D/lab-17.yaml
restart_falco
```

Exceptions are safer than broad `and not` clauses.

## Lab 18: Disable a default rule

```bash
cat > $RULES_D/lab-18.yaml << 'EOF'
- rule: Read sensitive file untrusted
  enabled: false
  override:
    enabled: replace
EOF
validate $RULES_D/lab-18.yaml
restart_falco
```

Verify with: journalctl -u $UNIT --since '10 sec ago'.

## Lab 19: Extend an existing list

```bash
cat > $RULES_D/lab-19-override.yaml << 'EOF'
- list: lab_download_tools
  items: [wget]
  override:
    items: append
EOF
validate $RULES_D/lab-19-override.yaml
restart_falco
```

`items: replace` would have dropped curl.

## Lab 20: Detect chmod +x and execution from /tmp

```bash
cat > $RULES_D/lab-20.yaml << 'EOF'
- rule: Lab exec from tmp
  desc: Lab exec from tmp
  condition: >
    spawned_process and container and proc.exepath startswith /tmp/
  output: "lab20 pod=%k8s.pod.name ns=%k8s.ns.name exe=%proc.exepath"
  priority: ERROR
EOF
validate $RULES_D/lab-20.yaml
restart_falco
sleep 20
journalctl -u $UNIT --since '20 sec ago' --no-pager | grep 'lab20' | tail -5
```

Bonus condition: evt.type in (chmod, fchmod, fchmodat) and evt.arg.mode contains S_IXUSR and container.

## Lab 21: Troubleshoot: Falco will not start (YAML)

```bash
cat > $RULES_D/lab-21.yaml << 'EOF'
- rule: Lab cat in pod
  desc: Lab cat in pod
  condition: >
    spawned_process and container and proc.name=cat
  output: "lab-cat pod=%k8s.pod.name ns=%k8s.ns.name"
  priority: WARNING
EOF
validate $RULES_D/lab-21.yaml
restart_falco
```

Use `journalctl -u $UNIT -n 30` and `falco -V <file>`.

## Lab 22: Troubleshoot: invalid field

```bash
cat > $RULES_D/lab-22.yaml << 'EOF'
- rule: Lab cat in pod
  desc: Lab cat in pod
  condition: >
    spawned_process and container and proc.name=cat
  output: "lab-cat pod=%k8s.pod.name ns=%k8s.ns.name"
  priority: WARNING
EOF
validate $RULES_D/lab-22.yaml
restart_falco
```

Look up fields with `falco --list`.

## Lab 23: Troubleshoot: undefined macro

```bash
cat > $RULES_D/lab-23.yaml << 'EOF'
- macro: lab_is_cat
  condition: proc.name=cat

- rule: Lab cat in pod
  desc: Lab cat in pod
  condition: >
    spawned_process and container and lab_is_cat
  output: "lab-cat pod=%k8s.pod.name ns=%k8s.ns.name"
  priority: WARNING
EOF
validate $RULES_D/lab-23.yaml
restart_falco
```

Macros and lists must be defined before the rule that uses them.

## Lab 24: Troubleshoot: rule loads but never alerts

```bash
cat > $RULES_D/lab-24.yaml << 'EOF'
- rule: Lab cat in pod
  desc: Lab cat in pod
  condition: >
    spawned_process and container and proc.name=cat
  output: "lab-cat pod=%k8s.pod.name ns=%k8s.ns.name"
  priority: WARNING
EOF
validate $RULES_D/lab-24.yaml
restart_falco
```

`container.id=host` means NOT in a container.

## Lab 25: Troubleshoot: valid rule, no alerts

```bash
cat > $RULES_D/lab-25.yaml << 'EOF'
- rule: Lab cat in pod
  desc: Lab cat in pod
  condition: >
    spawned_process and container and proc.name=cat
  output: "lab-cat pod=%k8s.pod.name ns=%k8s.ns.name"
  priority: WARNING
EOF
validate $RULES_D/lab-25.yaml
restart_falco
```

A later file or block can override an earlier rule.

## Lab 26: Troubleshoot: default alert shows, custom does not

```bash
set_key rule_matching all
restart_falco
```

With `rule_matching: first`, the first matching rule in load order wins.

## Lab 27: Troubleshoot: low priority alerts are missing

```bash
set_key priority debug
restart_falco
```

falco.yaml `priority` is the minimum severity that gets loaded.

## Lab 28: Troubleshoot: rules.d is ignored

```bash
sed -i -E 's|^#([[:space:]]*-[[:space:]]*/etc/falco/rules\.d)|\1|' /etc/falco/falco.yaml
restart_falco
```

Falco's startup log lists every rules file it loaded.

## Lab 29: Send JSON alerts to a file

```bash
set_key json_output true
sed -i '/^file_output:/,/filename:/ { s|enabled:.*|enabled: true|; s|filename:.*|filename: /var/log/falco-lab.json| }' /etc/falco/falco.yaml
restart_falco
sleep 15
tail -2 /var/log/falco-lab.json
```

Only the file_output block changes besides json_output.

## Lab 30: Full incident response

```bash
mkdir -p /opt/cks/30
journalctl -u $UNIT --since '2 min ago' --no-pager | grep -E '/etc/shadow|Package manager' > /opt/cks/30/alerts.log
tail -4 /opt/cks/30/alerts.log
# If an alert has only a container id:  crictl ps --id <id>
kubectl -n $NS scale deploy reporting updater --replicas=0
```

Confirm with `kubectl -n falco-lab get deploy`.
