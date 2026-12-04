// ============================================================
//  CUC Slides
//  A faithful Typst translation of the College Beamer layout,
//  with the Communication University of China identity.
//  16:9 · 960 × 540 pt
// ============================================================

// ---------- identity ---------------------------------------
#let wine      = rgb("#813A3D")
#let wine-deep = rgb("#672B2E")
#let ink       = rgb("#000000")
#let gray      = rgb("#6F6B66")
#let lightgray = rgb("#B9B3AA")
#let white     = rgb("#FFFFFF")

#let logo-path     = "assets/cuc-logo-white-solid.png"
#let building-path = "assets/cuc-facade-cover.png"

// ---------- type -------------------------------------------
#let serif = (
  "Linux Libertine", "Libertinus Serif", "Songti SC", "STSong", "Times New Roman",
)
#let mathfont = "New Computer Modern Math"

// ---------- geometry ---------------------------------------
#let page-width  = 960pt
#let page-height = 540pt

// ---------- small utilities --------------------------------
#let triangle(size, color) = box(
  width: size * 0.78, height: size,
  place(left + top, polygon(
    fill: color,
    (0pt, 0pt), (size * 0.72, size / 2), (0pt, size),
  )),
)

#let cuc-mark(size, square: true) = if square {
  box(
    width: size, height: size, fill: wine,
    align(center + horizon, image(logo-path, width: size * 0.68)),
  )
} else {
  image(logo-path, width: size)
}

// ---------- global deck setup -------------------------------
#let cuc-slides(body) = {
  set page(
    width: page-width, height: page-height, margin: 0pt,
    fill: white,
  )
  set text(
    font: serif, size: 15.5pt, fill: ink,
    lang: "zh", region: "cn",
    features: ("kern", "liga"),
  )
  set par(
    leading: 0.60em,
    spacing: 0.72em,
    justify: false,
    first-line-indent: 0em,
  )
  show math.equation: set text(font: mathfont, size: 1.04em)
  set list(
    indent: 0.9em,
    body-indent: 0.38em,
    spacing: 4pt,
    marker: triangle(5.2pt, wine),
  )
  set enum(
    indent: 1.0em,
    body-indent: 0.4em,
    spacing: 4pt,
    numbering: n => text(fill: wine, font: "Linux Libertine", size: 9pt)[#n.],
  )
  body
}

// ============================================================
//  COVER
// ============================================================
#let title-slide(
  title: [中国传媒大学\ 演示模板],
  subtitle: [CUC PRESENTATION TEMPLATE],
  author: [汇报人姓名],
  affiliation: [中国传媒大学 · 学院名称],
  date: [2026 年 12 月],
) = page(
  width: page-width, height: page-height, margin: 0pt, fill: white,
  {
    place(left + top, dx: 58pt, dy: 0pt, cuc-mark(87pt))
    place(right + bottom, dx: 6pt, dy: 20pt, image(building-path, width: 480pt))

    place(left + top, dx: 60pt, dy: 184pt, block(width: 470pt, {
      set par(leading: 0.80em, spacing: 0.8em)
      text(size: 40pt, weight: "regular", fill: wine, tracking: 0.005em)[#title]
      v(8pt)
      block[
        #set par(leading: 1.2em)
        #text(size: 14.2pt, fill: wine, tracking: 0.11em)[#smallcaps(subtitle)]
      ]
      v(25pt)
      block[
        #set par(leading: 1.58em)
        #text(size: 15.4pt, fill: ink)[#author]
        #linebreak()
        #text(size: 15.4pt, fill: ink)[#affiliation]
        #linebreak()
        #text(size: 15.4pt, fill: ink)[#date]
      ]
    }))
  },
)

// ============================================================
//  CONTENT PAGE
// ============================================================
#let slide(
  title: none,
  kicker: none,
  lead: none,
  body,
) = page(
  width: page-width, height: page-height, margin: 0pt, fill: white,
  {
    place(left + top, dx: 58pt, dy: 0pt, cuc-mark(87pt))

    pad(left: 58pt, right: 44pt, top: 108pt, bottom: 22pt, {
      if kicker != none {
        text(size: 7.2pt, fill: wine, tracking: 0.14em)[#smallcaps(kicker)]
        v(3pt)
      }
      if title != none {
        text(size: 27pt, weight: "regular", fill: wine, tracking: 0.003em)[#title]
      }
      if lead != none {
        v(5pt)
        block(width: 92%)[
          #set par(leading: 1.5em)
          #text(size: 12.2pt, fill: gray)[#lead]
        ]
      }
      v(13pt)
      body
    })

    place(right + bottom, dx: -44pt, dy: -17pt, context text(
      size: 7.6pt, fill: lightgray, font: "Linux Libertine",
    )[#counter(page).display("01")])
  },
)

// ============================================================
//  TABLE OF CONTENTS
// ============================================================
#let toc-slide(
  entries: (),
  active: 0,
  title: [Table of Contents],
  subtitle: [CUC · 2026],
) = page(
  width: page-width, height: page-height, margin: 0pt, fill: wine,
  {
    set text(fill: white)

    place(left + top, dx: 58pt, dy: 31pt, cuc-mark(57pt, square: false))
    place(left + top, dx: 174pt, dy: 49pt, block[
      #text(size: 28pt, weight: "regular", fill: white, tracking: 0.004em)[#title]
      #v(3pt)
      #text(size: 9.6pt, fill: white.transparentize(48%), tracking: 0.13em)[#subtitle]
    ])

    place(left + top, dx: 58pt, dy: 203pt, block(width: 620pt, {
      for (i, entry) in entries.enumerate() {
        let on = i == active
        block(below: 30pt)[
          #grid(
            columns: (auto, 1fr), column-gutter: 13pt,
            align: (left + horizon, left + horizon),
            triangle(8.5pt, if on { white } else { white.transparentize(52%) }),
            text(
              size: 19pt, weight: "regular",
              fill: if on { white } else { white.transparentize(52%) },
            )[#entry],
          )
        ]
      }
    }))

    place(right + bottom, dx: -44pt, dy: -17pt, context text(
      size: 7.6pt, fill: white.transparentize(55%), font: "Linux Libertine",
    )[#counter(page).display("01")])
  },
)

// ============================================================
//  SECTION DIVIDER
// ============================================================
#let section-slide(
  number: "01",
  title: [章节标题],
  subtitle: none,
) = page(
  width: page-width, height: page-height, margin: 0pt, fill: wine,
  {
    set text(fill: white)
    place(left + top, dx: 58pt, dy: 31pt, cuc-mark(57pt, square: false))
    place(right + top, dx: -30pt, dy: 86pt, text(
      font: "Linux Libertine", size: 190pt,
      fill: white.transparentize(93%),
      stroke: 0.55pt + white.transparentize(68%),
    )[#number])

    place(left + top, dx: 58pt, dy: 210pt, block(width: 560pt)[
      #text(size: 7.2pt, fill: white.transparentize(45%), tracking: 0.16em)[SECTION]
      #v(8pt)
      #text(size: 40pt, weight: "regular", fill: white)[#title]
      #if subtitle != none {
        v(8pt)
        block(width: 470pt)[
          #set par(leading: 1.55em)
          #text(size: 11.8pt, fill: white.transparentize(35%))[#subtitle]
        ]
      }
    ])
  },
)

// ============================================================
//  Q & A
// ============================================================
#let end-slide(
  title: [Q & A],
  subtitle: [Thank you for listening!],
  note: [欢迎批评指正 · 中国传媒大学],
) = page(
  width: page-width, height: page-height, margin: 0pt, fill: wine,
  {
    set text(fill: white)
    place(left + top, dx: 58pt, dy: 31pt, cuc-mark(57pt, square: false))

    align(center + horizon, block[
      #text(size: 50pt, weight: "regular", fill: white, tracking: 0.02em)[#title]
      #v(8pt)
      #text(size: 17pt, weight: "regular", fill: white)[#subtitle]
      #v(5pt)
      #text(size: 10.5pt, fill: white.transparentize(42%), tracking: 0.04em)[#note]
    ])
  },
)

// ============================================================
//  COMPONENTS
// ============================================================
#let h3(title) = block(above: 7pt, below: 5pt, sticky: true)[
  #text(size: 14pt, weight: "bold", fill: wine)[#title]
]

#let bullets(..items) = {
  set par(justify: false, leading: 0.64em, spacing: 0.45em)
  list(..items)
}

#let formula(body, tag: none) = block(width: 100%, above: 8pt, below: 8pt, {
  align(center, body)
  if tag != none {
    place(right + horizon, text(size: 7.4pt, fill: gray, font: "Linux Libertine")[(#tag)])
  }
})
