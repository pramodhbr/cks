# Answer Q11. Read the API server error

kubectl -n pss5 get events --field-selector reason=FailedCreate -o jsonpath='{.items[0].message}' > /root/pss5-error.txt

Set `seccompProfile: {type: RuntimeDefault}` at pod level, and on both containers set `allowPrivilegeEscalation: false` and `capabilities: {drop: ["ALL"]}`.
