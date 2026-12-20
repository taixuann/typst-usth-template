// ==========================================
// THESIS DETAILS: edit these, then fill in the front matter below
// ==========================================
#let cfg = (
  department: "DEPARTMENT OF ADVANCED MATERIALS SCIENCE AND NANOTECHNOLOGY",
  subtitle: "Research and Development",
  doc-type: "INTERNSHIP REPORT",
  author: "YOUR NAME",
  title: "Your Thesis Title",
  supervisor: [Dr. SUPERVISOR NAME \ Department, USTH],
  supervisor-name: "Dr. SUPERVISOR NAME",
  jury: "Internship Jury 2025-2026",
  date: "Month Year",
  cert-date: "Day Month Year",
  keywords: "Keyword one, keyword two, keyword three",
)

// Setup document wide styles according to the AMSN guidelines
#set page(
  paper: "a4",
  margin: (top: 2.5cm, bottom: 2.5cm, left: 2.5cm, right: 2.5cm),
  background: place(top + left, dx: 1.5cm, dy: 1.5cm, rect(width: 100% - 3cm, height: 100% - 3cm, stroke: 1pt + black)),
)

#set text(
  font: "Times New Roman",
  size: 13pt,
  fill: rgb("#000000"),
)

// List spacing rules
#set list(marker: ([•], [◦]), spacing: 1.5cm)
#set enum(spacing: 1.5cm)

// ==========================================
// CUSTOM HEADING STYLES
// ==========================================
#show heading.where(level: 1): it => block(
  width: 100%,
  stroke: (bottom: 1pt + rgb("#19365d")),
  inset: (bottom: 0.5em),
  above: 24pt,
  below: 18pt,
  text(fill: rgb("#19365d"), size: 22pt, weight: "bold", it.body),
)

#show heading.where(level: 2): it => block(
  width: 100%,
  above: 18pt,
  below: 12pt,
  text(fill: rgb("#000000"), size: 16pt, weight: "bold", it.body),
)

#show heading.where(level: 3): it => block(
  width: 100%,
  above: 12pt,
  below: 8pt,
  text(fill: black, size: 22pt, weight: "bold", it.body),
)

// ==========================================
// SCIENTIFIC TABLE STYLES (APA Three-Line)
// ==========================================
// APA-style: thick rules at top and bottom, thin rule below header,
// no vertical rules, no horizontal rules between data rows.
// Each table uses explicit table.hline() calls for the three lines.

#set table(
  stroke: none, // No default cell borders — use explicit hlines
  fill: none,
  inset: (x: 4pt, y: 2.5pt),
  align: center + horizon,
)

// All table cells: 10pt
#show table.cell: set text(size: 10pt)

// Header row (y=0): add bold
#show table.cell.where(y: 0): set text(weight: "bold")

// Table figure: "Table 1: caption" (bold, one line) above table body
#show figure.where(kind: table): it => {
  block(
    width: 100%,
  )[
    #align(center)[
      #strong(it.supplement + " " + context it.counter.display() + ": " + it.caption.body)
    ]
    #v(4pt)
    #it.body
  ]
}

// Figure caption styling (bold, 13pt)
// Numbering is set per-section: "1" for main body, "A.1" for Appendix A, etc.

#show figure.caption: it => [
  #set text(size: 13pt, font: "Times New Roman", fill: black, weight: "bold")
  #it.supplement #context it.counter.display(it.numbering)#it.separator #it.body
]

// ==========================================
// 1. COVER PAGE (AMSN DEPARTMENT TEMPLATE)
// ==========================================
#v(0.05cm)
#align(center, text(13pt, weight: "bold")[UNIVERSITY OF SCIENCE AND TECHNOLOGY OF HANOI])
#v(0.1cm)
#align(center, text(10.5pt, weight: "bold")[#cfg.department])

#v(0.2cm)
#align(center, image("figures/intro_img_usth-logo.png", width: 8cm))

#v(0.5cm)
#align(center, text(15pt)[#cfg.subtitle])
#v(0.2cm)
#align(center, text(26pt, weight: "bold")[#cfg.doc-type])

#v(0.2cm)
#align(center, text(13pt)[By])
#v(0.2cm)
#align(center, text(18pt, weight: "bold")[#cfg.author])

#v(0.2cm)
#align(center, text(13pt)[Title:])
#v(0.2cm)
#align(center, text(26pt, weight: "bold")[#cfg.title])

#v(2.0cm)
#align(center)[
  #grid(
    columns: (auto, auto),
    gutter: 1em,
    [*Supervisor(s):*], [#cfg.supervisor],
  )
]

#v(2cm)
#align(center, text(13pt, weight: "bold")[Hanoi, #cfg.date])

#set par(
  leading: 0.5em, // Exact 1.5 line spacing (line-height 150%) matching the HTML template
  justify: true,
  spacing: 1.5em, // Standard paragraph spacing
)

// ==========================================
// 2. PREFACE & PRE-CONTENTS (ROMAN NUMERALS)
// ==========================================
#pagebreak()
#set page(
  background: none, // Disable page border for the content pages
  numbering: "i", // Roman numerals for Preface elements
  margin: (top: 2.5cm, bottom: 2.5cm, left: 2.5cm, right: 2.5cm),
)
#counter(page).update(1) // Set preface pages count to 1

// SUPERVISOR CERTIFICATION
#v(0.0cm)
#grid(
  columns: (2fr, 8fr),
  align: (left + horizon, left + horizon),
  column-gutter: 0.2cm,
  [
    #image("figures/intro_img_usth-logo.png", width: 100%)
  ],
  [
    #set text(size: 11pt)
    #align(left)[
      *UNIVERSITÉ DES SCIENCES ET DES TECHNOLOGIES DE HANOI* \
      *UNIVERSITY OF SCIENCE & TECHNOLOGY OF HANOI* \
      *TRƯỜNG ĐẠI HỌC KHOA HỌC & CÔNG NGHỆ HÀ NỘI*
    ]
  ],
)
#v(0.15cm)

To whom it may concern,

I, *#cfg.supervisor-name* (Supervisor), certify that the thesis / internship report of *#cfg.author* is qualified to be presented in the #cfg.jury.

#v(1.0cm)
#align(right)[
  #h(-3.5cm) Hanoi, #cfg.cert-date \
  #v(0.2cm)
  *Supervisor's Signature*
]

#pagebreak()

// TABLE OF CONTENTS
// Contents, list of tables and list of figures build themselves from the headings
// and #figure captions: no manual editing needed.
#show outline.entry.where(level: 1): it => {
  if it.element.func() == heading {
    set text(weight: "bold")
    it
  } else {
    it
  }
}
#outline(title: "TABLE OF CONTENTS", depth: 1, indent: 1.5cm)
#pagebreak()

// ACKNOWLEDGEMENT
= ACKNOWLEDGEMENT

Thank the people and institutions who supported your work: supervisor, collaborators, colleagues, funders. State any AI-tool use here if required.

#v(1cm)
#pagebreak()

// LIST OF ABBREVIATIONS
= LIST OF ABBREVIATIONS

#pad(left: 50pt)[
  #grid(
    columns: (100pt, 1fr),
    row-gutter: 1.2em,
    [ABC], [Full name of abbreviation],
    [USTH], [University of Science and Technology of Hanoi],
  )
]
#pagebreak()

// LIST OF TABLES
= LIST OF TABLES
#outline(title: none, target: figure.where(kind: table))
#pagebreak()

// LIST OF FIGURES
= LIST OF FIGURES
#outline(title: none, target: figure.where(kind: image))
#pagebreak()

// ABSTRACT
= ABSTRACT
Summarise the context, method, key results and conclusion in one paragraph (about 200–300 words).

#v(0.5cm)
*Key words*: #cfg.keywords.

// ==========================================
// 3. MAIN THESIS SECTIONS (ARABIC NUMERALS)
// ==========================================
#pagebreak()
#set page(
  numbering: "1", // Standard page numbers start here
)
#counter(page).update(1) // Page 1 starts at Introduction!

#include "sections/introduction.typ"
#pagebreak()

#include "sections/objectives.typ"
#pagebreak()

#include "sections/methodology.typ"
#pagebreak()

#include "sections/results.typ"
#pagebreak()

#include "sections/conclusion.typ"
#pagebreak()

#include "sections/references.typ"
#pagebreak()

#include "sections/appendix.typ"
