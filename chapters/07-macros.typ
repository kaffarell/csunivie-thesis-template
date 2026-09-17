#import "../template.typ": note
#import "../metadata.typ": draft

= Macros and draft notes

Typst functions replace LaTeX macros. Put reusable functions in a separate file
and import them into the chapters that use them. For example:

```typ
#let complexity(body) = $cal(O)(#body)$
#complexity[$n log n$]
```

#let complexity(body) = $cal(O)(#body)$
The function produces #complexity[$n log n$].

== Draft notes

The `note` helper displays comments only when its `draft` argument is true.
Set `draft = true` in `metadata.typ` to display the note below. Set it to `false`
to hide notes in the final document.

#note(draft: draft, author: "Author")[Check this explanation before submission.]
