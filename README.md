<div align="center">
  <img src="figures/intro_img_usth-logo.png" alt="USTH logo" width="160">

  # USTH Thesis Template for Typst

  A [Typst](https://typst.app) template for internship reports and theses at the University of Science and Technology of Hanoi (USTH), following the AMSN department layout.
</div>

## Features

- Cover page, supervisor certification, table of contents, and lists of abbreviations, tables and figures
- Roman page numbers for front matter, Arabic for the body
- Single `cfg` block for title, author, supervisor, dates and keywords
- Heading, figure and three-line (APA) table styles preconfigured
- Per-appendix figure numbering (A.1, B.1, ...)
- IEEE-style bibliography from a BibTeX file
- Table of contents, lists of figures and tables, cross-references and the bibliography update automatically on every compile

## Preview

| Cover | Table of contents | List of figures |
|:-:|:-:|:-:|
| <img src="preview/cover.png" width="250"> | <img src="preview/contents.png" width="250"> | <img src="preview/list-of-figures.png" width="250"> |

| Chapter with figure | Results with table | References |
|:-:|:-:|:-:|
| <img src="preview/chapter.png" width="250"> | <img src="preview/results.png" width="250"> | <img src="preview/references.png" width="250"> |

## Use AI wisely

> [!IMPORTANT]
> The author asks that you do not use AI to write your thesis for you.

AI is part of how we work now, and it is a good copilot. It is not a substitute for your own writing. Ethics and critical thinking spark while you write: choosing the words, testing an argument, noticing what you do not yet understand. Hand that to a model and you lose the part that makes the work yours.

Use AI for what it does well, so you have more time for the thinking only you can do:

- **Do:** check formatting, fix Typst syntax and layout, proofread, check references and citation consistency, and explain a concept you are stuck on.
- **Don't:** generate your introduction, results, discussion or conclusion, or paste in text you have not understood and rewritten yourself.

Whatever you use, review it, verify it against your data and sources, and take full responsibility for it. If your department asks you to declare AI use, do it in the Acknowledgement.

### Companion tools by the same author

These tools are built around that idea: AI helps you plan, check and question your work, and you write every paragraph.

- [**rstack**](https://github.com/taixuann/rstack) is a set of research playbooks and principles for AI coding agents. It covers experimental design, analysis, writing and presentation. Every number is checked against a file, and a `critic` agent challenges your claims.
- [**t3-rstack**](https://github.com/taixuann/t3-rstack) is the same toolkit adapted for T3 Code, with model routing per role and multi-thread project coordination.

## Getting started

> [!NOTE]
> The template uses the **Times New Roman** font. Install it, or the build falls back to another font.

1. [Install Typst](https://github.com/typst/typst#installation), or use the [web app](https://typst.app).
2. Clone or download this repository.
3. Edit the `cfg` block at the top of `main.typ`.
4. Compile:

   ```sh
   typst compile main.typ      # builds main.pdf
   typst watch main.typ        # rebuilds on save
   ```

## Usage

| What | Where |
|------|-------|
| Title, author, supervisor, dates, keywords | `cfg` block at the top of `main.typ` |
| Acknowledgement, abbreviations, abstract | `main.typ` |
| Chapters I to V | `sections/introduction.typ`, `objectives.typ`, `methodology.typ`, `results.typ`, `conclusion.typ` |
| Appendices | `sections/appendix.typ` |
| Images | `figures/` |
| References | `references.bib` |

Cite a reference with `@key`, and refer to a figure or table through its label, for example `@fig_example`. The chapter files contain a working figure, table and citation to copy from.

To add an appendix, copy the block in `sections/appendix.typ`, then change `letter` and the heading.

## Project structure

```
.
├── main.typ                 # Page setup, styles, cover, front matter
├── references.bib           # Bibliography
├── figures/                 # Images (USTH logo included)
├── preview/                 # Page screenshots used in this README
└── sections/
    ├── introduction.typ
    ├── objectives.typ
    ├── methodology.typ
    ├── results.typ
    ├── conclusion.typ
    ├── references.typ       # Bibliography (IEEE style)
    └── appendix.typ
```

> [!TIP]
> Chapter order lives in the `#include` lines at the bottom of `main.typ`. Remove or reorder them to match your department's requirements.
