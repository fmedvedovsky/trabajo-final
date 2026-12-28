#let settings(document) = {
  set text(lang: "es", font: "Arial", size: 12pt)

  set page(paper: "a4", margin: 2.5cm)
  set par(justify: true, leading: 1.3em, spacing: 1.95em, first-line-indent: (amount: 1.5em, all: true))

  set heading(numbering: "1.1")

  set list(indent: 1em)

  show heading: set block(below: 1em)

  document
}
