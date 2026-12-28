#!/usr/bin/env bash
set -euo pipefail
export KUBECONFIG="${KUBECONFIG:-/etc/kubernetes/admin.conf}"
NS=falco-lab
NODE="${NODE:-$(hostname)}"
RULES_D=/etc/falco/rules.d
BK=/root/falco-lab-backup
[ "$(id -u)" = 0 ] || { echo "Run as root on the Falco node"; exit 1; }
UNIT=falco
for u in falco-modern-bpf falco-bpf falco-kmod; do
  if systemctl is-enabled -q "$u" 2>/dev/null || systemctl is-active -q "$u"; then UNIT=$u; break; fi
done

restart_falco() {
  systemctl reset-failed "$UNIT" 2>/dev/null || true
  systemctl restart "$UNIT" || true
  sleep 8
  systemctl is-active -q "$UNIT" && echo "Falco running ($UNIT)" || echo "Falco NOT running: journalctl -u $UNIT"
}
validate() { local a=(-V /etc/falco/falco_rules.yaml) f; for f in "$RULES_D"/*.yaml; do a+=(-V "$f"); done; falco "${a[@]}"; }
set_key() {
  if grep -q "^$1:" /etc/falco/falco.yaml; then sed -i "s|^$1:.*|$1: $2|" /etc/falco/falco.yaml
  else echo "$1: $2" >> /etc/falco/falco.yaml; fi
}
reset_lab() {
  mkdir -p "$BK" "$RULES_D"
  for f in falco.yaml falco_rules.local.yaml; do
    [ -f "$BK/$f" ] || { [ ! -f "/etc/falco/$f" ] || cp "/etc/falco/$f" "$BK/$f"; }
    [ ! -f "$BK/$f" ] || cp "$BK/$f" "/etc/falco/$f"
  done
  rm -f "$RULES_D"/lab-*.yaml /var/log/falco-lab.json
  kubectl delete ns falco-lab payments --ignore-not-found --wait=true
}
lab_init() {
  reset_lab
  set_key rule_matching all
  ns "$NS"
  restart_falco
}
ns() { kubectl create ns "$1" --dry-run=client -o yaml | kubectl apply -f - >/dev/null; }
spec() { # image command privileged
  cat << EOF
nodeName: $NODE
terminationGracePeriodSeconds: 1
containers:
- name: app
  image: $1
  securityContext:
    privileged: $3
  command:
  - sh
  - -c
  - |
    $2
EOF
}
pod() { # name ns image command privileged
  { printf 'apiVersion: v1\nkind: Pod\nmetadata:\n  name: %s\n  namespace: %s\nspec:\n' "$1" "$2"
    spec "$3" "$4" "$5" | sed 's/^/  /'; } | kubectl apply -f -
  kubectl -n "$2" wait --for=condition=Ready "pod/$1" --timeout=120s
}
deploy() { # name ns image command privileged
  { printf 'apiVersion: apps/v1\nkind: Deployment\nmetadata:\n  name: %s\n  namespace: %s\nspec:\n  selector:\n    matchLabels:\n      app: %s\n  template:\n    metadata:\n      labels:\n        app: %s\n    spec:\n' "$1" "$2" "$1" "$1"
    spec "$3" "$4" "$5" | sed 's/^/      /'; } | kubectl apply -f -
  kubectl -n "$2" rollout status "deploy/$1" --timeout=120s
}

STATE=/root/.falco-mock
mock_init() { lab_init; mkdir -p "$STATE"; rm -f "$STATE"/*; }
start_timer() { date +%s > "$STATE/start"; echo "Timer started: 7 minutes. Read question.md"; }
FAIL=0
ok() { if eval "$2" >/dev/null 2>&1; then echo "PASS  $1"; else echo "FAIL  $1"; FAIL=1; fi; }
begin_check() {
  set +e +o pipefail
  [ -f "$STATE/start" ] || { echo "Run setup.sh first"; exit 1; }
  T=$(( $(date +%s) - $(cat "$STATE/start") ))
  echo "Collecting fresh alerts..."; sleep 15
  LOG=$(journalctl -u "$UNIT" --since '12 sec ago' --no-pager)
}
has() { grep -qE -- "$1" <<< "$LOG"; }
finish() {
  echo "Time used: $((T/60))m $((T%60))s"
  [ "$T" -le 420 ] || { echo "FAIL  over 7 minutes"; FAIL=1; }
  [ "$FAIL" = 0 ] && echo "RESULT: PASS" || echo "RESULT: NOT YET"
}
