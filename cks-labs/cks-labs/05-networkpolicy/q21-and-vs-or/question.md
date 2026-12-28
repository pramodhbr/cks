# Q21. Selector AND versus OR mistake

Policy `db-allow` in `np3` must allow only Pods labelled `role=api` from namespaces labelled `team=shop`. It currently allows far more.
