# Falco CKS labs: questions

## Lab 01: Find how Falco is installed

Save to /opt/cks/01/info.txt: the active Falco systemd unit, the Falco version, and every `rules_files` entry from falco.yaml.

Run: `sudo bash labs/01-recon/setup.sh`

## Lab 02: Identify the pod behind an alert

A pod is reading /etc/shadow. Write `namespace/pod` to /opt/cks/02/pod.txt.

Run: `sudo bash labs/02-find-offender/setup.sh`

## Lab 03: Detect /dev/mem access and scale to zero

Three Deployments run in falco-lab (nvidia, cpu, ollama). Some open /dev/mem. Write a Falco rule to find them and scale ONLY the offenders to 0. Change nothing else.

Run: `sudo bash labs/03-devmem/setup.sh`

## Lab 04: Change the output format of an existing rule

Rule `Lab package manager in container` (in rules.d) is alerting. Change its output to exactly: time,container id,container name,user name. Do not edit the original file.

Run: `sudo bash labs/04-pkg-format/setup.sh`

## Lab 05: Modify a default rule: output and priority

Change `Terminal shell in container` so it has priority CRITICAL and output `time,user,process,container id`. Then trigger it with `kubectl -n falco-lab exec -it shelly -- bash`.

Run: `sudo bash labs/05-shell-priority/setup.sh`

## Lab 06: Capture alerts for a fixed duration

Run Falco for 30 seconds and save only alerts about /etc/shadow to /opt/cks/06/falco.log.

Run: `sudo bash labs/06-timed-capture/setup.sh`

## Lab 07: Custom rule scoped to a namespace

Alert (WARNING) on any shell started in namespace `payments`, not elsewhere. Start the output with `lab07`.

Run: `sudo bash labs/07-ns-shell/setup.sh`

## Lab 08: Match on image and file

Alert when /etc/shadow is read, only in containers from an nginx image. Output must start with `lab08` and include the image.

Run: `sudo bash labs/08-image-shadow/setup.sh`

## Lab 09: Detect writes below /etc

Alert on any file opened for writing under /etc inside a container. Prefix `lab09`.

Run: `sudo bash labs/09-write-etc/setup.sh`

## Lab 10: Detect changes to binary directories

Alert when a file is written under /bin, /sbin, /usr/bin or /usr/sbin in a container. Prefix `lab10`.

Run: `sudo bash labs/10-write-bin/setup.sh`

## Lab 11: Rule for specific pods only

Alert on any process started in pods whose name starts with `db-`. Prefix `lab11`.

Run: `sudo bash labs/11-pod-prefix/setup.sh`

## Lab 12: Detect outbound connections from a pod

Alert when a process in pod `frontend` opens an outbound connection. Prefix `lab12`, include the destination.

Run: `sudo bash labs/12-outbound/setup.sh`

## Lab 13: Detect netcat and similar tools

Alert when nc, ncat or socat starts in a container. Prefix `lab13`.

Run: `sudo bash labs/13-netcat/setup.sh`

## Lab 14: Detect a crypto miner with a list

Alert (CRITICAL) when a process named xmrig or minerd starts. Keep the names in a list. Prefix `lab14`. Then scale the offending Deployment to 0.

Run: `sudo bash labs/14-miner/setup.sh`

## Lab 15: Detect ServiceAccount token reads

Alert when `cat` reads the ServiceAccount token. Prefix `lab15`.

Run: `sudo bash labs/15-sa-token/setup.sh`

## Lab 16: Reduce noise by appending to a condition

`Lab temp file write` is noisy because of pod `logger`. Exclude only that pod, without editing the original file.

Run: `sudo bash labs/16-append-condition/setup.sh`

## Lab 17: Add an exception to a rule

Using `exceptions` (not the condition), stop `Read sensitive file untrusted` alerting for pod `backup-agent`. Other pods must still alert.

Run: `sudo bash labs/17-exceptions/setup.sh`

## Lab 18: Disable a default rule

Disable `Read sensitive file untrusted` without editing falco_rules.yaml.

Run: `sudo bash labs/18-disable-rule/setup.sh`

## Lab 19: Extend an existing list

`Lab download tool` detects curl only. Add wget by overriding the list.

Run: `sudo bash labs/19-append-list/setup.sh`

## Lab 20: Detect chmod +x and execution from /tmp

Alert when any program runs from /tmp in a container. Prefix `lab20`. Bonus: add a second rule for chmod adding the execute bit.

Run: `sudo bash labs/20-tmp-exec/setup.sh`

## Lab 21: Troubleshoot: Falco will not start (YAML)

Falco is not working after a change. Find the cause and fix it so `Lab cat in pod` alerts.

Run: `sudo bash labs/21-ts-yaml/setup.sh`

## Lab 22: Troubleshoot: invalid field

Falco is not working after a change. Find the cause and fix it so `Lab cat in pod` alerts.

Run: `sudo bash labs/22-ts-field/setup.sh`

## Lab 23: Troubleshoot: undefined macro

Falco is not working after a change. Find the cause and fix it so `Lab cat in pod` alerts.

Run: `sudo bash labs/23-ts-macro/setup.sh`

## Lab 24: Troubleshoot: rule loads but never alerts

Falco runs without errors, but `Lab cat in pod` never alerts. Fix it.

Run: `sudo bash labs/24-ts-silent/setup.sh`

## Lab 25: Troubleshoot: valid rule, no alerts

`Lab cat in pod` looks correct but is silent. Check all loaded rule files.

Run: `sudo bash labs/25-ts-disabled/setup.sh`

## Lab 26: Troubleshoot: default alert shows, custom does not

`Lab shadow custom` never fires although pod `t` reads /etc/shadow. Keep both it and the default rule alerting.

Run: `sudo bash labs/26-ts-first-match/setup.sh`

## Lab 27: Troubleshoot: low priority alerts are missing

`Lab cat notice` (priority NOTICE) is valid but never appears. Fix the configuration.

Run: `sudo bash labs/27-ts-priority/setup.sh`

## Lab 28: Troubleshoot: rules.d is ignored

A valid rule in /etc/falco/rules.d never alerts. Fix the configuration.

Run: `sudo bash labs/28-ts-rules-path/setup.sh`

## Lab 29: Send JSON alerts to a file

Configure Falco to write alerts as JSON to /var/log/falco-lab.json.

Run: `sudo bash labs/29-file-output/setup.sh`

## Lab 30: Full incident response

In falco-lab, find every Deployment that reads /etc/shadow or runs a package manager. Save the alerts to /opt/cks/30/alerts.log, then scale only those Deployments to 0.

Run: `sudo bash labs/30-incident/setup.sh`
