// Typst adaptation of Christoph Loitzenbauer's UniVieCS_Thesis LaTeX class.

#let labels(lang) = if lang == "de" {
  (contents: "Inhaltsverzeichnis", tables: "Tabellenverzeichnis",
   figures: "Abbildungsverzeichnis", algorithms: "Algorithmenverzeichnis",
   listings: "Quellcodeverzeichnis", algorithm: "Algorithmus", listing: "Listing")
} else {
  (contents: "Contents", tables: "List of Tables", figures: "List of Figures",
   algorithms: "List of Algorithms", listings: "List of Listings",
   algorithm: "Algorithm", listing: "Listing")
}

// PDF author metadata requires plain text, while the cover accepts rich content.
#let plain-text(value) = {
  if type(value) == str { value }
  else if value.func() == linebreak { " " }
  else if value.has("text") { value.text }
  else if value.has("children") { value.children.map(plain-text).join() }
  else if value.has("body") { plain-text(value.body) }
  else { "" }
}

#let title-page(
  kind: "master", title: [], author: [], degree: auto, year: "2026",
  programme-code: [], programme: auto, supervisor: [], co-supervisor: none,
  logo: image("assets/logo.jpg", width: 72mm, alt: "Universität Wien"),
  sans-font: "Nimbus Sans",
) = {
  let bachelor = kind == "bachelor"
  let degree = if degree == auto {
    if bachelor { "Bachelor of Science (BSc)" } else { "Master of Science (MSc)" }
  } else { degree }
  let programme = if programme == auto {
    if bachelor { "Bachelorstudium Informatik" } else { "Masterstudium Informatik" }
  } else { programme }

  page(
    paper: "a4", margin: (top: 20mm, bottom: 20mm, x: 25mm),
    header: none, footer: none, numbering: none,
  )[
    #set text(font: sans-font, size: 11pt, lang: "de")
    #set par(justify: false, leading: 0.65em, first-line-indent: 0pt)
    #align(right, logo)
    #v(10mm)
    #v(0.5fr)
    #align(center)[
      #text(size: if bachelor { 19pt } else { 21pt }, weight: "bold",
        if bachelor { "BACHELORARBEIT / BACHELOR'S THESIS" }
        else { "MASTERARBEIT / MASTER'S THESIS" }
      )
    ]
    #v(8mm)
    #align(center)[
      #if bachelor {
        [Titel der Bachelorarbeit / Title of the Bachelor's Thesis]
      } else {
        [Titel der Masterarbeit / Title of the Master's Thesis]
      }
      #v(3mm)
      #text(size: 20pt)[„#title“]
    ]
    #v(6mm)
    #v(0.3fr)
    #align(center)[
      verfasst von / submitted by
      #v(2mm)
      #text(size: 13pt, author)
    ]
    #v(7mm)
    #v(0.4fr)
    #align(center)[
      #text(size: 10pt)[
        angestrebter akademischer Grad / in partial fulfilment of the requirements for the degree of
      ]
      #v(2mm)
      #text(size: 13pt, degree)
    ]
    #v(6mm)
    #v(1fr)
    Wien, #year / Vienna, #year
    #v(9mm)
    #grid(
      columns: (84mm, 1fr), column-gutter: 5mm, row-gutter: 5mm,
      [Studienkennzahl lt. Studienblatt / \ degree programme code as it appears on \ the student record sheet:],
      programme-code,
      [Studienrichtung lt. Studienblatt / \ degree programme as it appears on \ the student record sheet:],
      programme,
      [Betreut von / Supervisor:], supervisor,
      ..if co-supervisor != none {
        ([Mitbetreut von / Co-Supervisor:], co-supervisor)
      } else { () },
    )
  ]
}

// Keep native counters monotonic and derive chapter-local numbers from the
// target's location. Thus captions, forward references, and outlines agree.
#let chapter-number(target, n) = context {
  let elements = query(target).filter(e => e.numbering != none)
  let element = elements.at(n - 1)
  let chapters = query(selector(heading.where(level: 1)).before(element.location()))
    .filter(h => h.numbering != none)
  if chapters.len() == 0 {
    numbering("1", n)
  } else {
    let h = chapters.last()
    let previous = query(selector(target).before(h.location())).filter(e => e.numbering != none).len()
    numbering(h.numbering, counter(heading).at(h.location()).first())
    [.]
    numbering("1", n - previous)
  }
}

#let thesis(
  kind: "master", title: "Thesis title", author: "First name Last name",
  degree: auto, year: "2026", programme-code: "UA …", programme: auto,
  supervisor: "Supervisor name", co-supervisor: none,
  lang: "en", keywords: (), description: none,
  font: "New Computer Modern", sans-font: "Nimbus Sans",
  font-size: 11pt, two-sided: true,
  margin: auto,
  logo: image("assets/logo.jpg", width: 72mm, alt: "Universität Wien"),
  acknowledgements: none, abstract: none, kurzfassung: none,
  contents: true, lists: ("table", "figure", "algorithm", "listing"),
  body,
) = {
  assert(kind in ("bachelor", "master"), message: "kind must be bachelor or master")
  assert(lang in ("en", "de"), message: "lang must be en or de")
  for kind in lists {
    assert(kind in ("table", "figure", "algorithm", "listing"), message: "Unknown list: " + kind)
  }
  let names = labels(lang)
  let body-margin = if margin != auto { margin } else if two-sided {
    (inside: 25mm, outside: 35mm, top: 25mm, bottom: 30mm)
  } else { (x: 30mm, top: 25mm, bottom: 30mm) }
  set document(title: title, author: plain-text(author), keywords: keywords, description: description)
  set text(font: font, size: font-size, lang: lang, region: if lang == "en" { "GB" } else { "AT" })
  set par(justify: true, leading: 0.65em, first-line-indent: 1em)
  set page(paper: "a4", margin: body-margin, binding: left, numbering: "1",
    footer: context {
      let p = here().page()
      let ends = query(metadata.where(value: "univie-before-break"))
      let starts = query(metadata.where(value: "univie-after-break"))
      let blank = ends.zip(starts).any(pair =>
        pair.first().location().page() < p and p < pair.last().location().page())
      if not blank {
        align(if not two-sided { center } else if calc.odd(p) { right } else { left },
          counter(page).display(page.numbering))
      }
    })
  set heading(numbering: "1.1", supplement: if lang == "de" { "Kapitel" } else { "Chapter" })
  show heading: set text(font: sans-font, weight: "bold")
  show heading.where(level: 1): h => {
    metadata("univie-before-break")
    pagebreak(weak: true, to: if two-sided { "odd" } else { none })
    metadata("univie-after-break")
    v(10mm)
    block(above: 0pt, below: 8mm, h)
  }
  show heading.where(level: 1): set text(size: 20pt)
  show heading.where(level: 2): set text(size: 15pt)
  show heading.where(level: 3): set text(size: 12pt)
  show figure.where(kind: image): set figure(numbering: n => chapter-number(figure.where(kind: image), n))
  show figure.where(kind: table): set figure(numbering: n => chapter-number(figure.where(kind: table), n))
  show figure.where(kind: "algorithm"): set figure(numbering: n => chapter-number(figure.where(kind: "algorithm"), n))
  show figure.where(kind: "listing"): set figure(numbering: n => chapter-number(figure.where(kind: "listing"), n))
  set math.equation(numbering: n => [(#chapter-number(math.equation.where(block: true), n))])
  show figure.caption: set text(size: 10pt)
  show raw: set text(font: "DejaVu Sans Mono", size: 9pt)
  show raw.where(block: true): r => block(
    width: 100%, fill: rgb("f2f2eb"), radius: 2pt,
    inset: (y: 10pt), outset: (x: 10pt), r,
  )
  show outline.entry: set par(first-line-indent: 0pt)

  title-page(kind: kind, title: title, author: author, degree: degree, year: year,
    programme-code: programme-code, programme: programme,
    supervisor: supervisor, co-supervisor: co-supervisor, logo: logo, sans-font: sans-font)

  // Preserve a blank cover verso when preparing a two-sided book.
  if two-sided { page(header: none, footer: none, numbering: none)[] }
  set page(numbering: "i")
  counter(page).update(1)
  {
    set heading(numbering: none)
    if acknowledgements != none {
      heading(if lang == "de" { "Danksagung" } else { "Acknowledgements" })
      acknowledgements
    }
    if abstract != none {
      heading("Abstract")
      [#set text(lang: "en", region: "GB"); #abstract]
    }
    if kurzfassung != none {
      heading("Kurzfassung")
      [#set text(lang: "de", region: "AT"); #kurzfassung]
    }
    if contents {
      heading(outlined: false, names.contents)
      outline(title: none, depth: 3)
    }
    for kind in lists {
      let target = if kind == "table" { table } else if kind == "figure" { image } else { kind }
      // Empty lists disappear automatically when sample chapters are removed.
      context if query(figure.where(kind: target)).len() > 0 {
        let title = names.at((table: "tables", figure: "figures", algorithm: "algorithms", listing: "listings").at(kind))
        heading(numbering: none, title)
        outline(title: none, target: figure.where(kind: target))
      }
    }
  }
  metadata("univie-before-break")
  pagebreak(weak: true, to: if two-sided { "odd" } else { none })
  metadata("univie-after-break")
  set page(numbering: "1")
  counter(page).update(1)
  counter(heading).update(0)
  body
}

#let unnumbered(title, body) = [
  #heading(numbering: none, title)
  #body
]

#let appendices(body) = {
  counter(heading).update(0)
  set heading(numbering: "A.1", supplement: context if text.lang == "de" { "Anhang" } else { "Appendix" })
  body
}

#let code-listing(caption: none, body) = figure(
  align(left, body), kind: "listing", supplement: context labels(text.lang).listing, caption: caption,
)

#let algorithm(caption: none, body) = figure(
  block(width: 100%, inset: (y: 8pt), stroke: (top: 0.5pt, bottom: 0.5pt), body),
  kind: "algorithm", supplement: context labels(text.lang).algorithm, caption: caption,
)

#let note(body, draft: false, author: "Note") = if draft {
  block(width: 100%, fill: rgb("fff4cf"), inset: 8pt)[*#author:* #body]
}
