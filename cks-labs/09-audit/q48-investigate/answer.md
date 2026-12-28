# Answer Q48. Find who deleted a Secret

jq -r 'select(.verb=="delete" and .objectRef.resource=="secrets" and .objectRef.name=="db-pass") | .user.username' /root/sample-audit.log > /root/culprit.txt
