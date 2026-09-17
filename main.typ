#import "template.typ": thesis, appendices
#import "metadata.typ": metadata

// CLI inputs are optional; metadata.typ is the usual place to configure a thesis.
#let options = metadata + (
  kind: sys.inputs.at("kind", default: metadata.kind),
  lang: sys.inputs.at("lang", default: metadata.lang),
  two-sided: sys.inputs.at("two-sided", default: repr(metadata.two-sided)) == "true",
)

#show: thesis.with(
  ..options,
  acknowledgements: include "front-matter/acknowledgements.typ",
  abstract: include "front-matter/abstract.typ",
  kurzfassung: include "front-matter/kurzfassung.typ",
  // Remove list names to omit them. Lists with no matching figures are skipped.
  lists: ("table", "figure", "algorithm", "listing"),
)

// Replace these demonstration chapters with your thesis.
#include "chapters/00-using-the-template.typ"
#include "chapters/01-ordinary-text.typ"
#include "chapters/02-displayed-text.typ"
#include "chapters/03-tables-and-images.typ"
#include "chapters/04-code.typ"
#include "chapters/05-algorithms.typ"
#include "chapters/06-acronyms-and-glossary.typ"
#include "chapters/07-macros.typ"

// Change the CSL style here to match your supervisor's preferred citation style.
#bibliography("bibliography.bib", style: "ieee")
#include "back-matter/acronyms.typ"
#include "back-matter/glossary.typ"
#appendices(include "back-matter/appendix.typ")
