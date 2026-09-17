#import "../template.typ": unnumbered
#import "../glossary.typ": acronym-list

#context unnumbered(if text.lang == "de" { "Abkürzungsverzeichnis" } else { "Acronyms" })[
  #acronym-list()
]
