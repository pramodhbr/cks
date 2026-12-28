# Answer Q21. Selector AND versus OR mistake

Two list items mean OR. Merge them into one item for AND:

    - from:
      - namespaceSelector: {matchLabels: {team: shop}}
        podSelector: {matchLabels: {role: api}}
