// Add your own entries here. Both lists are sorted by their displayed names.
#let acronyms = (
  gcd: (short: "GCD", long: "Greatest Common Divisor"),
  lcm: (short: "LCM", long: "Least Common Multiple"),
)
#let terms = (
  typst: (name: "Typst", description: [A markup-based typesetting system for documents.]),
  maths: (name: "Mathematics", description: [The study of structures, quantities, and patterns.]),
)

// The first automatic use expands the acronym; subsequent uses are short.
// Explicit forms do not change the first-use state.
#let acronym(key, form: "auto") = {
  assert(form in ("auto", "short", "long", "full"), message: "Unknown acronym form")
  let entry = acronyms.at(key)
  let used = state("univie-acronym-" + key, false)
  context {
    let form = if form == "auto" { if used.get() { "short" } else { "full" } } else { form }
    link(label("acronym-" + key), if form == "short" { entry.short }
      else if form == "long" { entry.long }
      else { [#entry.long (#entry.short)] })
  }
  if form == "auto" { used.update(true) }
}

#let term(key) = link(label("term-" + key), terms.at(key).name)

#let acronym-list() = {
  for (key, entry) in acronyms.pairs().sorted(key: pair => pair.at(1).short) {
    block[
      #strong(entry.short) #label("acronym-" + key)
      #h(1em) #entry.long
    ]
  }
}

#let glossary-list() = {
  for (key, entry) in terms.pairs().sorted(key: pair => pair.at(1).name) {
    block[
      #strong(entry.name) #label("term-" + key)
      #parbreak()
      #entry.description
    ]
  }
}
