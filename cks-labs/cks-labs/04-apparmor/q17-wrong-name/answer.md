# Answer Q17. Pod references the wrong profile

`describe pod` shows the profile is not found. `aa-status | grep lab` gives the loaded name `k8s-lab-nowrite`. Correct `localhostProfile` and `kubectl replace --force`.
