// Standalone spine or unfolded jacket, seen from outside the binding.
#import "style.typ" as en
#import "fa/style.typ" as fa
#import "back-cover.typ": back-cover
#import "fa/back-cover.typ": back-cover as back-fa

#let persian = sys.inputs.at("lang", default: "en") == "fa"
#let book = if persian { fa } else { en }
#let spread = sys.inputs.at("view", default: "spine") == "jacket"
#let width = float(sys.inputs.at("width-mm", default: if persian { "20" } else { "17" })) * 1mm
#assert(width >= 8mm, message: "Allow at least 8 mm for a lettered spine.")
// Reserve 2 mm on either side of the lettering for the folds.
#let scale = calc.min(1, (width - 4mm) / 13mm)
#let cream = rgb("#fff8e6")

#let vertical(copy, size, weight, color, rtl: persian) = rotate(
  if persian { -90deg } else { 90deg }, reflow: true,
  text(font: if rtl { fa.face } else { en.sans }, lang: if rtl { "fa" } else { "en" },
    top-edge: "bounds", bottom-edge: "bounds", size: size * scale,
    tracking: if rtl { 0em } else { -.028em }, weight: weight, fill: color, copy)
)

#let spine = block(width: width, height: 297mm, breakable: false, fill: rgb("#0a1f2c"))[
  #place(top + center, dy: 15mm, image("art/spine-planet.svg", width: 13mm * scale))
  #place(top + center, dy: 37mm, vertical(book.title, if persian { 39pt } else { 37pt }, "bold", cream))
  #if persian {
    place(top + center, dy: 128mm, vertical(en.title, 15pt, "regular", cream, rtl: false))
  }
  #place(bottom + center, dy: -45mm, vertical(book.author, if persian { 24pt } else { 22pt }, "medium", en.mint))
  #place(top + center, dy: 263mm, line(length: 12mm * scale, stroke: 0.6pt + rgb("#50827f")))
  // A planet between parentheses echoes the back cover.
  #place(top + center, dy: 272mm, box(width: 12mm * scale, height: 6mm * scale)[
    #place(center + horizon, text(font: en.mono, size: 18pt * scale,
      top-edge: "bounds", bottom-edge: "bounds", weight: "bold", fill: en.mint, "( )"))
    #place(center + horizon, circle(radius: 1.2mm * scale, fill: rgb("#ff9260")))
  ])
]

#set document(title: book.title, author: book.author)
#set page(width: width + (if spread { 420mm } else { 0mm }), height: 297mm,
  margin: 0pt, fill: en.dark)
#if spread {
  let panels = if persian { (fa.jacket(), spine, back-fa) } else { (back-cover, spine, en.jacket()) }
  grid(columns: (210mm, width, 210mm), rows: 297mm, ..panels)
} else {
  spine
}
