# Q103. Run a Pod in a gVisor sandbox

The runtime has a handler `runsc`. Create RuntimeClass `gvisor` and Pod `sandboxed` in `sb-gv` (image `nginx:1.27`) using it. Verify with `dmesg`.
