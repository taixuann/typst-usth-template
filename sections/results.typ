= IV/ RESULTS AND DISCUSSION
// Table captions go above the table (figure captions stay below).
#show figure.where(kind: table): set figure.caption(position: top)

== 1/ First Result

Present and discuss the result. Refer to @fig_example and @tab_example.

// Three-line (APA) table: header bold via main.typ, rules drawn explicitly.
#figure(
  table(
    columns: 3,
    table.hline(stroke: 1.5pt),
    [Column A], [Column B], [Column C],
    table.hline(stroke: 0.75pt),
    [1], [2], [3],
    [4], [5], [6],
    table.hline(stroke: 1.5pt),
  ),
  caption: [Caption describing the table.],
) <tab_example>

== 2/ Second Result
