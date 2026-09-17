#import "../glossary.typ": acronym, term

= Acronyms and glossary

Define abbreviations and terminology in `glossary.typ`. The first use of an
acronym expands it: #acronym("gcd"). Later uses show only the abbreviation:
#acronym("gcd"). Another example is #acronym("lcm").

You can request an explicit form with `form: "short"`, `form: "long"`, or
`form: "full"`. For example, the full form is #acronym("lcm", form: "full").
Explicit forms do not change the automatic first-use state.

Glossary terms such as #term("typst") and #term("maths") link to their definitions.
The back matter prints all defined entries in alphabetical order. Remove unused
definitions before submitting your thesis.
