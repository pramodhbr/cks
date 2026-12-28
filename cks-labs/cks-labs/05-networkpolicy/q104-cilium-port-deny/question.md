# Q104. Deny one egress port with Cilium

(Cilium) In `np9`, Pods `app=scraper` must not reach TCP 25 anywhere. All other egress must keep working.
