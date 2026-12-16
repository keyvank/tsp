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
#let names = ("Preface", "Compute!", "Hear!", "See!", "Think!", "Trust!", "Fly!", "Reading further", "Glossary")
#let subtitles = (
  "How to read this book and run the experiments",
  "From a switch to a programmable computer",
  "Synthesizing music and sending bits through sound",
  "From a pixel to two ways of drawing a world",
  "Teaching a circuit to see patterns and predict words",
  "Letters, money and proofs about hidden numbers",
  "Simulating motion, electronics and machines",
)
#let files = ("0-preface", "1-compute", "2-hear", "3-see", "4-think", "5-trust", "6-fly", "7-reading", "8-glossary")
#let trail(ch, id, body) = context {
  if target() == "html" {
    html.elem("a", attrs: (href: files.at(ch) + ".html#" + id), body)
  } else {
    let dest = query(label(id)).first().location()
    link(dest, [#body #text(font: sans, size: 8.5pt, fill: teal)[(p. #dest.page())]])
  }
}
#let numeral(n) = if n < 10 { "0" + str(n) } else { str(n) }
#let eyebrow(body, color: teal) = text(font: mono, size: 8.5pt, fill: color,
  tracking: 0.1em, weight: "semibold", upper(body))

#let descriptions = json("descriptions.json")
#let finale(body) = context {
  if target() == "html" { body } else { block(breakable: false, body) }
}
#let plate(file, width, body) = context {
  let description = descriptions.at(file)
  if target() == "html" {
    html.elem("figure", attrs: ("data-plate": file))[
      #html.elem("img", attrs: (src: "assets/" + file, alt: description, loading: "lazy",
        style: "width:" + str(width / 1% ) + "%"))
      #html.elem("figcaption", body)
    ]
  } else {
    figure(image("assets/" + file, width: width, alt: description), caption: body)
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

#let mint = rgb("#83e4ce")
#let cover(first, second, credit, body) = page(paper: "a4", fill: dark,
    margin: 0pt, header: none, footer: none)[
  #set text(fill: rgb("#fff8e6"), font: sans)
  #set par(justify: false)
  #place(top + left, dx: 19mm, dy: 17mm)[
    #text(size: 72pt, weight: "bold", tracking: -0.045em, first)
  ]
  #place(top + left, dx: 19mm, dy: 41mm)[
    #text(size: 72pt, weight: "bold", tracking: -0.045em, second)
  ]
  #body
  #place(top + left, dx: 20mm, dy: 263mm, line(length: 170mm, stroke: 0.6pt + rgb("#50827f")))
  #place(top + left, dx: 20mm, dy: 270mm, block(width: 170mm)[
    #text(size: 16pt, weight: "bold", credit)
  ])
]

#let jacket() = cover([The Super], [Programmer], author)[
  #place(top + left, dx: 20.5mm, dy: 71mm)[
    #text(size: 19pt, font: serif, style: "italic", fill: mint)[
      A colorful introduction to engineering!
    ]
  ]
  #place(top + center, dy: 85mm, image("art/knot.svg", width: 194mm))
]

#let chapters = heading.where(level: 1)
#let contents() = context {
  let all = query(chapters)
  let sections = query(heading.where(level: 2))
  set par(justify: false, leading: .44em)
  set text(font: sans)
  text(size: 40pt, weight: "bold", tracking: -.04em)[Contents]
  v(4mm)
  for (i, chapter) in all.slice(0, 7).enumerate() {
    let dest = chapter.location()
    link(dest, block(width: 100%, above: 0pt, below: 0pt,
      stroke: (top: 0.55pt + hair), inset: (y: 7.7mm))[
      #grid(columns: (9%, 54%, 27%, 10%), align: horizon,
        eyebrow(numeral(i), color: rust),
        stack(dir: ttb, spacing: 7pt,
          text(size: 21pt, weight: "bold", names.at(i)),
          text(size: 9.5pt, fill: gray, subtitles.at(i))),
        image("art/chapter-" + str(i) + ".svg", width: 100%),
        align(right, text(font: mono, size: 12pt, str(dest.page()))))
    ])
  }
  line(length: 100%, stroke: hair + .6pt)
  v(3mm)
  grid(columns: (1fr, 1fr), gutter: 10mm, ..(7,8).map(i => {
    let dest = all.at(i).location()
    link(dest, block(width: 100%)[
      #text(size: 13pt, weight: "bold", names.at(i)) #h(1fr)
      #text(font: mono, fill: teal, str(dest.page()))
    ])
  }))
  v(1fr)
  eyebrow[Detailed contents on the following three pages]
  for (j, group) in ((1, 2), (3, 4), (5, 6)).enumerate() {
    pagebreak()
    eyebrow[Contents  /  Chapters #numeral(group.first()) and #numeral(group.last())]
    v(8mm)
    grid(columns: (1fr, 1fr), gutter: 10mm, ..group.map(i => {
      let start = all.at(i).location()
      let end = all.at(i+1).location().page()
      eyebrow(numeral(i), color: rust)
      v(3pt)
      link(start, text(size: 23pt, weight: "bold", names.at(i)))
      v(4mm)
      set text(size: 10.5pt)
      set par(leading: 2.3pt, spacing: 0pt)
      for s in sections {
        let loc = s.location()
        if start.page() <= loc.page() and loc.page() < end {
          link(loc, block(breakable: false, width: 100%, spacing: 0pt, inset: (y: 5.1pt),
              stroke: (top: hair + .35pt))[
            #grid(columns: (1fr, 24pt), s.body,
              align(right, text(font: mono, fill: teal, size: 9pt, str(loc.page()))))
          ])
        }
      }
    }))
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
        let edges = query(<listing-edge>).filter(edge => edge.location().page() < n)
        let continued = edges.len() > 0 and edges.last().value == "start"
        let nearby = query(heading.where(level: 2)).filter(h => h.location().page() < n)
        let section = if nearby.len() > 0 and nearby.last().location().page() >= query(chapters).at(index).location().page() { nearby.last().body } else { [] }
        set text(font: sans, fill: gray, size: 8.7pt)
        set par(justify: false)
        if calc.odd(n) {
          eyebrow(if index in range(1,7) { numeral(index) + "  /  " + names.at(index) } else { names.at(index) })
          h(1fr)
          if continued { eyebrow[Listing continued] } else { section }
        } else {
          eyebrow(title)
          h(1fr)
          if continued { eyebrow[Listing continued] } else { author }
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
  show chapters: set heading(numbering: n => if n > 1 and n <= 7 { str(n - 1) })
  show chapters: it => context {
    let i = counter(heading).at(it.location()).first() - 1
    counter(figure.where(kind: image)).update(0)
    block(width: 100%, above: 0pt, below: 11pt)[
      #eyebrow(if i == 0 { "Preface" } else if i > 6 { "Reference" } else { "Chapter  /  " + numeral(i) }, color: rust)
      #v(4mm)
      #text(font: sans, size: if i == 0 or i > 6 { 37pt } else { 54pt },
        tracking: -.04em, weight: "bold", it.body)
      #v(5mm)
      #if i <= 6 { image("art/chapter-" + str(i) + ".svg", width: 100%) } else {
        line(length: 100%, stroke: hair + 1pt)
      }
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
  show raw: set text(font: mono, size: 0.96em, fill: dark, ligatures: false)
  show raw.where(block: true): it => {
    let output = it.lang == none
    // Locate the actual first and last lines, even when a panel moves as a unit.
    show raw.line: row => {
      if row.number == 1 { [#metadata("start")<listing-edge>] }
      row
      if row.number == row.count { [#metadata("end")<listing-edge>] }
    }
    set par(leading: 0.47em, justify: false)
    set text(size: 9.25pt)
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
