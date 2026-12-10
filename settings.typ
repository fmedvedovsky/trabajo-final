#let settings(document) = {
  set text(lang: "es", font: "Arial", size: 12pt)

  set page(paper: "a4", margin: 2.5cm)
  set par(justify: true, leading: 0.85em, first-line-indent: (amount: 1.5em, all: true))

  set heading(numbering: "1.1")

  show heading: set block(below: 1em)

  document
}
