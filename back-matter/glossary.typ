#import "../template.typ": unnumbered
#import "../glossary.typ": glossary-list

#context unnumbered(if text.lang == "de" { "Glossar" } else { "Glossary" })[
  #glossary-list()
]
