// Shared primitives. Keep the text, code and maths native in both targets.
#let ink = rgb("#142e3c")
#let dark = rgb("#102837")
#let teal = rgb("#007570")
#let rust = rgb("#b54323")
#let gray = rgb("#496370")
#let hair = rgb("#bdd1d1")
#let mist = rgb("#f2f7f6")
#let sans = "IBM Plex Sans"
#let mono = "IBM Plex Mono"
#let serif = "Source Serif 4"
#let title = "The Super Programmer"
#let author = "Keyvan Kambakhsh"
#let names = ("Preface", "Compute!", "Hear!", "See!", "Think!", "Trust!", "Fly!")
#let numeral(n) = if n < 10 { "0" + str(n) } else { str(n) }
#let eyebrow(body, color: teal) = text(font: mono, size: 8.5pt, fill: color,
  tracking: 0.1em, weight: "semibold", upper(body))

#let plate(file, width, body) = context {
  if target() == "html" {
    html.elem("figure", attrs: ("data-plate": file))[
      #html.elem("img", attrs: (src: "assets/" + file, alt: "", loading: "lazy",
        style: "width:" + str(width / 1% ) + "%"))
      #html.elem("figcaption", body)
    ]
  } else {
    figure(image("assets/" + file, width: width), caption: body)
  }
}

#let soundtrack(song, artist) = context {
  if target() == "html" {
    html.elem("p", attrs: (class: "track"))[
      #strong[Music of the chapter] #song #sym.dash.em #artist
    ]
  } else {
    block(above: 9pt, below: 17pt)[
      #eyebrow[Music of the chapter] #h(4pt)
      #text(font: sans, size: 9.5pt, fill: gray)[#song — #artist]
    ]
  }
}

#let jacket() = page(paper: "a4", fill: dark, margin: 0pt)[
  #set text(fill: rgb("#fff8e6"), font: sans)
  #place(top + left, dx: 19mm, dy: 17mm)[
    #text(size: 72pt, weight: "bold", tracking: -0.045em)[The Super]
  ]
  #place(top + left, dx: 19mm, dy: 41mm)[
    #text(size: 72pt, weight: "bold", tracking: -0.045em)[Programmer]
  ]
  #place(top + left, dx: 20.5mm, dy: 71mm)[
    #text(size: 19pt, font: serif, style: "italic", fill: rgb("#83e4ce"))[
      A colorful introduction to engineering!
    ]
  ]
  #place(top + center, dy: 85mm, image("art/knot.svg", width: 194mm))
  #place(top + left, dx: 20mm, dy: 263mm, line(length: 170mm, stroke: 0.6pt + rgb("#50827f")))
  #place(top + left, dx: 20mm, dy: 270mm)[
    #text(size: 16pt, weight: "bold")[#author]
  ]
]

#let chapters = heading.where(level: 1)
#let contents() = context {
  let all = query(chapters)
  let sections = query(heading.where(level: 2))
  set par(justify: false, leading: .44em)
  set text(font: sans)
  text(size: 40pt, weight: "bold", tracking: -.04em)[Contents]
  v(8mm)
  for (i, chapter) in all.enumerate() {
    let dest = chapter.location()
    link(dest, block(width: 100%, above: 0pt, below: 0pt,
      stroke: (top: 0.55pt + hair), inset: (y: 6.7mm))[
      #grid(columns: (10%, 40%, 38%, 12%), align: horizon,
        eyebrow(numeral(i), color: rust),
        text(size: 21pt, weight: "bold", names.at(i)),
        image("art/chapter-" + str(i) + ".svg", width: 100%),
        align(right, text(font: mono, size: 12pt, str(dest.page()))))
    ])
  }
  pagebreak()
  // Two pages of section titles, grouped by chapter, with live links.
  for (j, group) in ((0, 1, 2, 3), (4, 5, 6)).enumerate() {
    if j > 0 { pagebreak() }
    eyebrow[Contents  /  Sections]
    v(6mm)
    columns(2, gutter: 9mm, {
      set text(size: 9.5pt)
      set par(leading: 2pt, spacing: 3pt)
      for i in group {
        if i in (2, 5) { colbreak() }
        let start = all.at(i).location()
        let end = if i+1 == all.len() { 100000 } else { all.at(i+1).location().page() }
        block(sticky: true, above: 13pt, below: 7pt, width: 100%)[
          #eyebrow(numeral(i), color: rust) #h(4pt)
          #text(size: 15pt, weight: "bold", names.at(i))
        ]
        for s in sections {
          let loc = s.location()
          if start.page() <= loc.page() and loc.page() < end {
            link(loc, block(breakable: false, width: 100%, above: 0pt, below: 3.4pt)[
              #grid(columns: (1fr, 22pt), s.body,
                align(right, text(font: mono, fill: teal, size: 8pt, str(loc.page()))))
            ])
          }
        }
      }
    })
  }
}

#let typeset(body) = {
  set document(title: title, author: author)
  set text(font: serif, size: 11pt, fill: ink, lang: "en", hyphenate: auto)
  set par(justify: true, leading: 0.58em, spacing: 0.92em)
  set page(paper: "a4", margin: (inside: 32mm, outside: 28mm, top: 24mm, bottom: 25mm))
  jacket()
  contents()
  set page(
    header: context {
      let n = here().page()
      let index = query(chapters).filter(h => h.location().page() < n).len() - 1
      if index >= 0 and not query(chapters).any(h => h.location().page() == n) {
        let nearby = query(heading.where(level: 2)).filter(h => h.location().page() <= n)
        let section = if nearby.len() > 0 { nearby.last().body } else { [] }
        set text(font: sans, fill: gray, size: 8.7pt)
        set par(justify: false)
        if calc.odd(n) {
          eyebrow(numeral(index) + "  /  " + names.at(index))
          h(1fr)
          section
        } else {
          eyebrow(title)
          h(1fr)
          author
        }
        v(3pt)
        line(length: 100%, stroke: hair + .55pt)
      }
    },
    footer: context {
      let n = here().page()
      set text(font: mono, size: 9.5pt, fill: ink)
      if calc.odd(n) { h(1fr) }
      if calc.even(n) { str(n); h(7pt) }
      box(width: 18pt, height: 2pt, fill: teal, baseline: 2pt)
      if calc.odd(n) { h(7pt); str(n) }
    }
  )
  show chapters: set heading(numbering: n => if n > 1 { str(n - 1) })
  show chapters: it => context {
    let i = counter(heading).at(it.location()).first() - 1
    counter(figure.where(kind: image)).update(0)
    block(width: 100%, above: 0pt, below: 11pt)[
      #eyebrow(if i == 0 { "Preface" } else { "Chapter  /  " + numeral(i) }, color: rust)
      #v(4mm)
      #text(font: sans, size: if i == 0 { 37pt } else { 54pt },
        tracking: -.04em, weight: "bold", it.body)
      #v(5mm)
      #image("art/chapter-" + str(i) + ".svg", width: 100%)
    ]
  }
  show heading.where(level: 2): it => block(above: 18pt, below: 9pt, sticky: true)[
    #set par(justify: false, leading: .29em)
    #text(font: sans, weight: "bold", size: 18pt, tracking: -.022em, fill: teal,
      hyphenate: false, it.body)
  ]
  show heading.where(level: 3): it => block(above: 13pt, below: 7pt, sticky: true)[
    #text(font: sans, weight: "bold", size: 13pt, fill: ink, it.body)
  ]
  show link: set text(fill: teal)
  set list(marker: text(fill: rust)[•], spacing: .5em)
  set enum(spacing: .5em)
  set raw(theme: none, tab-size: 4)
  show raw: set text(font: mono, size: 0.86em, fill: dark, ligatures: false)
  show raw.where(block: true): it => {
    let output = it.lang == none
    set par(leading: 0.41em, justify: false)
    set text(size: 10pt)
    block(width: 100%, inset: (x: 10pt, y: 8pt),
      stroke: (left: 1.65pt + if output { rust } else { teal }),
      fill: if output { rgb("#fcf6ef") } else { mist },
      breakable: it.text.split("\n").len() > 9, above: 10pt, below: 10pt,
      it)
  }
  set figure(gap: 8pt)
  show figure: set block(above: 15pt, below: 15pt)
  show figure.caption: it => context {
    let n = counter(heading).at(it.location()).first() - 1
    let k = counter(figure.where(kind: image)).at(it.location()).first()
    set text(font: sans, size: 9.4pt, fill: gray)
    set par(justify: false, leading: .37em)
    align(left, grid(columns: (60pt, 1fr), column-gutter: 5pt,
      eyebrow("Fig. " + str(n) + "." + str(k)), it.body))
  }
  set table(inset: (x: 8pt, y: 4pt), align: center + horizon,
    stroke: none, fill: (x,y) => if y == 0 { dark } else if calc.odd(y) { mist })
  show table: set text(font: sans, size: 9.6pt)
  show table: it => align(center, block(breakable: false, it))
  show table.cell.where(y: 0): set text(fill: white, weight: "bold")
  show math.equation.where(block: true): set block(above: 10pt, below: 10pt)
  body
}
