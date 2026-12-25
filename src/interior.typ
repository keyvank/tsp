// Shared production rules for teaching plates and listings. All sizes are
// fractions of the live text area, so both bindings keep the same image scale.
#let system = json("visuals.json")
#let swatch(key) = rgb(system.palette.at(key))
#let plate-size(file, requested, medium) = {
  let minimum = system.minimumWidth.at(file, default: 0) * 1%
  let width = if requested < minimum { minimum } else { requested }
  // Cap the raster plates at 300 ppi in the 150 mm print column.
  let maximum = system.maxPrintWidth.at(file, default: 100) * 1%
  if medium == "paged" and width > maximum { maximum } else { width }
}

// Numbers are distances, arrows point to the first visitor. Keep the same
// coordinates and arrow directions in both editions, including the RTL reader.
#let route-board() = context {
  let board = (
    "2↓", "3↓", "4←", "5←", "6←",
    "1↓", "2↓", "×",  "6↑", "7↑",
    "0",  "1←", "×",  "7↑", "8↑",
    "1↑", "2↑", "×",  "6↓", "7↓",
    "2↑", "3↑", "4←", "5←", "6←",
  )
  let waves = ("9ae2d0", "b6ece4", "c4e6f4", "d2dcfa", "e4d7f0",
               "f5cfdf", "fad2c0", "ffdba1", "ffe87d")
  let shade(s) = if s == "×" { "bec8cf" } else { waves.at(int(s.first())) }
  if target() == "html" {
    html.elem("div", attrs: (dir: "ltr", class: "route-board"), board.map(s =>
      html.elem("span", attrs: (style: "background:#" + shade(s)), s)).join())
  } else {
    set text(font: "IBM Plex Sans", dir: ltr, size: 12pt, weight: "bold")
    align(center, block(breakable: false, grid(columns: (36pt,) * 5, gutter: 2pt,
      ..board.map(s => block(width: 100%, fill: rgb(shade(s)),
        inset: (y: 5pt), align(center, s))))))
  }
}

#let caption(number, body, rtl: false) = {
  let key = if rtl { 55pt } else { 63pt }
  set par(justify: false, leading: if rtl { .72em } else { .42em })
  set text(size: if rtl { 10pt } else { 9.5pt }, fill: swatch("slate"))
  block(width: 100%, breakable: false, above: 0pt, below: 0pt)[
    #grid(columns: (key, 1fr), gutter: 9pt,
      block(width: 100%, inset: (top: 6pt), stroke: (top: 1.6pt + swatch("teal")))[
        #text(weight: "bold", fill: swatch("teal"), number)
      ],
      block(width: 100%, inset: (top: 6pt), stroke: (top: .55pt + swatch("line")), body))
  ]
}

#let listing(it) = {
  let example = it.lang == none
  let rail = swatch(if example { "rust" } else { "teal" })
  // Keep the text native. Continuation markers travel with the printed lines.
  show raw.line: row => {
    if row.number == 1 { [#metadata("start")<listing-edge>] }
    row
    if row.number == row.count { [#metadata("end")<listing-edge>] }
  }
  set text(dir: ltr, lang: "en", size: 9.5pt)
  set par(leading: .47em, justify: false)
  set align(left)
  block(width: 100%, inset: (left: 11pt, right: 9pt, y: 9pt),
        stroke: (left: 2pt + rail),
        fill: swatch(if example { "warm" } else { "wash" }),
        // Keep half-page experiments (including the FFT) in one piece.
        breakable: it.text.split("\n").len() > 28, above: 11pt, below: 11pt, it)
}
