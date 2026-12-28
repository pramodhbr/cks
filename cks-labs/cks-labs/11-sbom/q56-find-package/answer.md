# Answer Q56. Find the image with a given package

for v in 3.19 3.16 3.20; do echo "== $v"; syft alpine:$v -q | grep libcrypto; done

Map the image with the match to its Pod and delete it. Check the SBOM rather than guessing from the tag.
