= Displayed text

== Quotations

Here is the opening question from the English abstract as a block quotation:

#quote(block: true)[
  How many divisions does it take to find the greatest common divisor of two
  integers?
]

== Lists

- Start with 48 and 18.
- Repeat these steps until the second number is zero:
  + Divide the first number by the second and keep the remainder.
  + Replace the first number with the second, and the second with the remainder.
- Return the first number.

A numbered list uses `+` instead of `-`. Definition lists use a slash:

/ Quotient: The number of whole times 18 fits into 48, namely 2.
/ Remainder: What’s left over, in this case $48 - 2 dot 18 = 12$.

== Display equations

A displayed equation can contain several aligned lines:

$
  f(x) &= (x + 1)^2 \
       &= x^2 + 2x + 1
$ <expanded-polynomial>

Use `#math.equation(numbering: none)[$ ... $]` to suppress a particular equation's
number. For example:

#math.equation(block: true, numbering: none, $Gamma times psi = x'' + y^2 + z_i^n$)
