#import "../template.typ": algorithm

= Algorithms

Here is the Python loop from @gcd-code in pseudocode. The `algorithm` helper
adds a caption and an entry in the list of algorithms. The steps inside are
ordinary Typst markup.

#algorithm(caption: [Euclid's algorithm.])[
  *Input:* Nonnegative integers $a$ and $b$, not both zero. \
  *Output:* Their greatest common divisor.

  + *while* $b != 0$ *do*
    #block(inset: (left: 1.5em))[
      $r <- a mod b$ \
      $a <- b$ \
      $b <- r$
    ]
  + *return* $a$
] <euclid-algorithm>

For a trace of @euclid-algorithm with $a = 48$ and $b = 18$, see @appendix-material.
