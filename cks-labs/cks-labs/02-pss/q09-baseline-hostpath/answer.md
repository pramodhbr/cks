# Answer Q9. hostPath rejected by baseline

Remove `hostNetwork: true` and replace `hostPath` with `emptyDir: {}`. Apply again.
