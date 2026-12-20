= APPENDICES

// ==========================================
// Appendix A  (copy this block for B, C, ...; change `letter` and the heading)
// Figure/table numbers restart as A.1, A.2, ...
// ==========================================
#let letter = "A"
#set figure(numbering: (n) => [#letter.#n])
#counter(figure.where(kind: image)).update(0)
#counter(figure.where(kind: table)).update(0)

== Appendix A

Supplementary material goes here.

#figure(
  image("../figures/example-figure.pdf", width: 80%),
  caption: [Appendix figures are numbered A.1, A.2, ... and also appear in the List of Figures.],
) <fig_appendix_example>
