#import "../template.typ": code-listing

= Code

Inline code uses backticks, for example `print("Hello")`. Fenced code blocks
preserve whitespace and support syntax highlighting. Use `code-listing` for a
captioned example that appears in the list of listings, such as @gcd-code.

#code-listing(caption: [Euclid's algorithm in Python.])[
  ```python
  def gcd(a: int, b: int) -> int:
      """Return the greatest common divisor of two integers."""
      a, b = abs(a), abs(b)
      while b:
          a, b = b, a % b
      return a
  ```
] <gcd-code>

Long source files can be loaded with `read` and passed to `raw` with a language:

```typ
#code-listing(caption: [My implementation.])[
  #raw(read("example.py"), lang: "python", block: true)
]
```

Split very long captioned listings into logical parts so each fits on a page.
