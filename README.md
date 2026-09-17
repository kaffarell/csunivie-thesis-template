# Computer science thesis template for the University of Vienna

An unofficial Typst port of Christoph Loitzenbauer’s 2021 LaTeX template for
bachelor’s and master’s theses. The bilingual title page uses the logo from
the original template. Check the faculty’s current requirements before submitting.

## Build the PDF

Install [Typst](https://typst.app/) (tested with 0.15.1) and Nimbus Sans
(`gsfonts` on Arch Linux, `fonts-urw-base35` on Debian and Ubuntu).
From the project directory, run:

```sh
typst compile main.typ thesis.pdf --pdf-standard a-2b
```

Replace `compile` with `watch` to rebuild on save. The template needs no
external Typst packages. If Nimbus Sans isn’t listed by `typst fonts`, you
can set `sans-font` in `thesis.with` in [main.typ](main.typ) to another
installed font.

In the Typst web app, upload the `.typ` and `.bib` files and the `assets/`
folder, keeping the directory structure. Select `main.typ` as the main file
and upload Nimbus Sans or choose an available font.

## Start your thesis

Fill in [metadata.typ](metadata.typ). Set `kind` to `"bachelor"` or
`"master"` and replace `UA …` with the full programme code from your student
record sheet. Check the programme name and degree on the cover. If the
Computer Science defaults don’t match, replace `auto` with the exact wording.

For a long title, use square brackets and put a backslash where you want
the line to break:

```typ
title: [Computing the Greatest Common Divisor \ on Eight-Bit Processors],
```

Edit the abstracts in [front-matter/](front-matter/). If you don’t need
acknowledgements, remove the `acknowledgements:` line from `main.typ`.

Create `chapters/introduction.typ` with `= Introduction` as its first line.
In `main.typ`, replace the example chapter includes with:

```typ
#include "chapters/introduction.typ"
```

Add one `#include` per chapter, in reading order. Keep the example files
around if you want to look up how to typeset [code](chapters/04-code.typ),
[algorithms](chapters/05-algorithms.typ) or [tables and images](chapters/03-tables-and-images.typ).

Add references to [bibliography.bib](bibliography.bib) and cite them by key,
e.g. `@lamport94`. To switch from IEEE to another
[citation style](https://typst.app/docs/reference/model/bibliography/),
change `style` in the `#bibliography` call in `main.typ`.

The last three lines of `main.typ` add the acronym list, glossary and appendix.
Remove the ones you don’t need. Both lists print every entry in
[glossary.typ](glossary.typ), even if you never use it.

## Layout

By default, chapters start on right-hand pages. If the PDF has blank pages
between chapters, that’s why. Set `two-sided: false` in `metadata.typ` for
equal margins, centred page numbers and no extra blank pages.

Set `lang: "de"` for German headings, captions, references and hyphenation.
The title page stays bilingual.

In `main.typ`, remove a name from `lists` to leave out a list of figures,
tables, algorithms or listings. Empty lists disappear automatically.

## Make targets

`make watch` writes `build/thesis.pdf` using your settings. Plain `make`
builds both `build/bachelor.pdf` and `build/master.pdf`, overriding `kind`.
You can also override settings for a single build:

```sh
typst compile main.typ draft.pdf --input lang=de --input two-sided=false
```

`make check` compiles the examples and checks the PDF text, pagination and
embedded fonts. It needs Python 3 and Poppler’s `pdftotext`, `pdfinfo` and
`pdffonts`. The checks expect the original example chapters and don’t
independently validate PDF/A conformance.
