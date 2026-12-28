# Answer Q22. Troubleshoot blocked traffic

Three problems: `back-in` uses the wrong label (`frontend`) and wrong port (8080), and DNS egress is missing. Set label `front`, port 80, and add an egress policy for UDP/TCP 53. Test: `kubectl -n np4 exec front -- wget -qO- -T2 back`.
