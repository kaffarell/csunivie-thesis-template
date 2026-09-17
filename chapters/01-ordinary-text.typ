= Ordinary text <ordinary-text>

One or more blank lines start a new paragraph. Line breaks in the source normally
behave like spaces. Typst uses `//` for a line comment and `/* ... */` for a block
comment.

Use _emphasis_ or *strong emphasis* to highlight a phrase. Quotes such as
"this sentence" follow the document language. A nonbreaking space keeps names
such as Dr.~Example together.#footnote[
  Type `Dr.~Example` to keep the title and surname on the same line.
]

== Citations and references

Typst uses the same syntax for citations and cross-references. `@lamport94`
points to Lamport's LaTeX manual @lamport94 in `bibliography.bib`, whereas
`@using-template` points to @using-template. You can also refer to an equation
before it appears, as in @sum-equation.

== Mathematics

Inline formulas such as $x - 3y + z = 7$ fit within a paragraph. Use spaces inside
the dollar signs to display an equation on its own line:

$ a + b = c $ <sum-equation>

Equations, tables, figures, algorithms, and listings are numbered within each
chapter. References update when you move the corresponding content.
