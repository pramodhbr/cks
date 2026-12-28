# Falco readiness mock

Use a throwaway cluster. Run as root on the Falco node.

For each task folder (m1 to m4):
1. `sudo bash m1-write-rules/setup.sh`  (starts the timer)
2. Solve question.md without opening solutions/.
3. `sudo bash m1-write-rules/check.sh`

Run check.sh when you finish; its own wait is not counted in your time.
Ready = RESULT: PASS on all four, twice, on different days.
`sudo bash reset.sh` restores your Falco config.
