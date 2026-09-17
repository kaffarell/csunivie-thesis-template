#!/usr/bin/env python3
"""Compile real thesis variants and verify their extracted PDF contents.

Requires Typst and Poppler (pdftotext, pdfinfo, pdffonts).
Run from any directory: python3 tests/verify.py
"""

from pathlib import Path
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]


def run(*args):
    result = subprocess.run(args, cwd=ROOT, text=True, capture_output=True)
    assert result.returncode == 0, result.stderr
    assert not result.stderr.strip(), result.stderr
    return result.stdout


def compile_pdf(source, output, *inputs):
    run("typst", "compile", "--root", str(ROOT), str(source), str(output),
        "--pdf-standard", "a-2b", *inputs)
    pages = run("pdftotext", "-layout", str(output), "-").split("\f")[:-1]
    info = run("pdfinfo", str(output))
    assert "A4" in info and "Tagged:          yes" in info
    fonts = run("pdffonts", str(output)).splitlines()[2:]
    assert fonts and all(re.search(r"\byes\s+yes\s+yes\b", font) for font in fonts)
    return pages


def main():
    build = ROOT / "build"
    build.mkdir(exist_ok=True)
    with tempfile.TemporaryDirectory(prefix="verify-", dir=build) as temporary:
        tmp = Path(temporary)
        for kind in ("master", "bachelor"):
            for lang, two_sided in (("en", "true"), ("de", "false")):
                pages = compile_pdf(ROOT / "main.typ", tmp / f"{kind}-{lang}.pdf",
                    "--input", f"kind={kind}", "--input", f"lang={lang}",
                    "--input", f"two-sided={two_sided}")
                text = "\n".join(pages)
                assert ("MASTERARBEIT" if kind == "master" else "BACHELORARBEIT") in pages[0]
                assert ("Master of Science" if kind == "master" else "Bachelor of Science") in pages[0]
                assert "Co-Supervisor" not in pages[0]
                table = "Table" if lang == "en" else "Tabelle"
                for expected in (f"{table} 4.1", f"{table} A.1", "Listing 5.1", "(2.1)"):
                    assert text.count(expected) >= 2, expected
                assert "Greatest Common Divisor (GCD)" in text
                assert "Check this explanation before submission." not in text
                for i, page in enumerate(pages, 1):
                    if re.match(r"\d+ (Using|Ordinary|Displayed|Tables|Code|Algorithms|Acronyms|Macros)", page):
                        if two_sided == "true":
                            assert i % 2 == 1, (i, page[:60])
                    # No stray page numbers on otherwise blank inserted versos.
                    assert not re.fullmatch(r"\s*(?:[ivxlcdm]+|\d+)\s*", page)
                if two_sided == "false":
                    assert all(page.strip() for page in pages)
                print(f"PASS {kind}, {lang}, two-sided={two_sided}: {len(pages)} pages")

        for kind in ("master", "bachelor"):
            source = tmp / f"long-{kind}.typ"
            source.write_text(r'''
#import "/template.typ": thesis
#show: thesis.with(
  kind: "KIND", title: [A Long Thesis Title \ Spanning Three Lines \ About Computer Science],
  author: [First name Middle name \ Last name, BSc],
  supervisor: [Univ.-Prof. First name Last name \ Department of Computer Science],
  co-supervisor: [Dr. First name Last name \ Research Group],
  two-sided: false, contents: false,
)
= Introduction
The body starts here.
'''.replace("KIND", kind))
            pages = compile_pdf(source, tmp / f"long-{kind}.pdf")
            assert len(pages) == 2, f"Multiline {kind} cover overflowed: {len(pages)} pages"
            assert "Co-Supervisor" in pages[0] and "Research Group" in pages[0]
            assert "List of" not in "\n".join(pages)
            assert pages[1].rstrip().endswith("1")
            print(f"PASS multiline {kind} cover, optional front matter, empty lists")

        source = tmp / "references.typ"
        source.write_text(r'''
#import "/template.typ": thesis, appendices, note
#show: thesis.with(contents: false, lists: ())
= First
Forward references: @second-table, @appendix-table, and @second-equation.
#figure(table(columns: 1, [First]), caption: [First table.]) <first-table>
#figure(table(columns: 1, [Second]), caption: [Second table.]) <first-extra>
#figure(table(columns: 1, [Not numbered]), numbering: none, caption: [Unnumbered.])
$ a = b $ <first-equation>
#math.equation(block: true, numbering: none, $b = c$)
#pagebreak()
This is a second page of the same chapter.
#figure(table(columns: 1, [Third]), caption: [Third table.]) <first-later>
= Second
Backward references: @first-table, @first-extra, @first-later, and @first-equation.
#figure(table(columns: 1, [Fourth]), caption: [Fourth table.]) <second-table>
$ c = d $ <second-equation>
#note(draft: true)[Visible draft marker.]
#note(draft: false)[Hidden draft marker.]
#appendices[
  = Extra
  #figure(table(columns: 1, [Appendix]), caption: [Appendix table.]) <appendix-table>
  Forward/backward check: @second-table, @appendix-table.
]
''')
        pages = compile_pdf(source, tmp / "references.pdf")
        assert pages[1].strip() == "" and pages[2].startswith("1 First")
        assert pages[2].rstrip().endswith("1")
        text = "\n".join(pages)
        for expected in ("Table 1.1", "Table 1.2", "Table 1.3", "Table 2.1",
                         "Table A.1", "(1.1)", "(2.1)"):
            assert text.count(expected) >= 2, expected
        assert "Visible draft marker." in text and "Hidden draft marker." not in text
        print("PASS forward/backward references, multipage chapters, unnumbered figures, draft notes")


if __name__ == "__main__":
    main()
