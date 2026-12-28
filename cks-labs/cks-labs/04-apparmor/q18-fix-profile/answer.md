# Answer Q18. Profile is too strict

`deny` beats any allow, so adding an allow for `/tmp` is not enough. Replace the rules with:

    file,
    deny /{,[^t]**,t[^m]**,tm[^p]**} w,

A simpler exam-style variant denies only named paths, e.g. `deny /etc/** w,`. Reload with `apparmor_parser -r /etc/apparmor.d/k8s-lab-writer` and recreate the Pod. Test writes to `/tmp/a` and `/root/a`.
