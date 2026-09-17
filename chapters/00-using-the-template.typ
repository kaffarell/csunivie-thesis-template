= Using the template <using-template>

Start with `metadata.typ`. Set `kind` to `"bachelor"` or `"master"`, fill in
your details and copy the full programme code from your student record sheet.
Check that the programme name and degree on the cover match your record.

If the title wraps in an awkward place, choose the line break yourself:

```typ
title: [Computing the Greatest Common Divisor \ on Eight-Bit Processors],
```

== Your first chapter

Create `chapters/introduction.typ` and start it with:

```typ
= Introduction <intro>

== Motivation
```

In `main.typ`, replace the example chapter includes with
`#include "chapters/introduction.typ"`. You can now refer to the introduction
from another chapter with `@intro`, even if you change its title later.

== Blank pages

Chapters start on right-hand pages by default. If you’re reading the PDF
on screen, you may prefer `two-sided: false` in `metadata.typ`. Each chapter
then starts on the next page.

See `README.md` for build instructions and PDF/A export.
