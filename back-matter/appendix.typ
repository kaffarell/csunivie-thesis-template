= Tracing Euclid’s algorithm <appendix-material>

Starting with 48 and 18, we divide $a$ by $b$ and carry the divisor and
remainder over to the next row of @appendix-parameters.

#figure(
  table(
    columns: 4, inset: 8pt, stroke: 0.5pt,
    table.header([$a$], [$b$], [Quotient], [Remainder]),
    [48], [18], [2], [12],
    [18], [12], [1], [6],
    [12], [6], [2], [0],
  ),
  caption: [Three iterations of Euclid’s algorithm for 48 and 18.],
) <appendix-parameters>

The last division leaves no remainder, so 6 divides both 12 and 6.
Working backwards, it also divides $18 = 12 + 6$ and $48 = 2 dot 18 + 12$.
Conversely, any common divisor of 48 and 18 must divide $48 - 2 dot 18 = 12$
and hence $18 - 12 = 6$. So 6 is the greatest common divisor.
