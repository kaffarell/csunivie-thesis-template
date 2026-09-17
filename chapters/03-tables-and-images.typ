= Tables and images

== Tables

Wrap a table in `figure` to give it a caption, reference label, and an entry in
the list of tables. Typst detects the table automatically; see @heading-table.

#figure(
  table(
    columns: (auto, 1fr), inset: 8pt, stroke: 0.5pt,
    table.header([*Syntax*], [*Heading level*]),
    [`= Chapter`], [Chapter],
    [`== Section`], [Section],
    [`=== Subsection`], [Subsection],
    [`==== Subsubsection`], [Subsubsection],
  ),
  caption: [The heading hierarchy in Typst.],
) <heading-table>

== Images

Image paths are relative to the file containing the `image` call. Supply an
alternative description with `alt` for readers using assistive technology.
@university-logo demonstrates an image with a caption.

#figure(
  image("../assets/logo.jpg", width: 65%, alt: "University of Vienna seal and wordmark"),
  caption: [The University of Vienna logo supplied with the LaTeX template.],
) <university-logo>
