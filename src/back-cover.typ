// Also exported as a standalone page for the web reader.
#import "style.typ": cover, cover-page, mint, sans, serif, mono, title, author

#let drawing = "art/bits-to-orbits.svg"
#let description = "A mint line starts as a digital pulse, turns into a sound wave and sweeps into orbit around a copper planet."
#let lead = [My kind of]
#let last = [lab.]
#let opener = [I can run out of transistors. I can even burn them. \ I’ve never run out of parentheses.]
#let workshop = [
  As a kid, I used to put together electronics kits for fun. I knew what the soldering iron did. What I couldn’t figure out was how typing a bunch of funny characters on a screen made a robot move.
]
#let experiments = [
  Those characters became my building blocks. Here’s the laboratory I could afford: a collection of Python programs where you can wire up a computer, tune a radio and bring a rocket back to Earth.
]
#let invitation = [Need a transistor? Type one. Need a planet? Same price.]
#let address = "keyvan.me/tsp"

#let back-cover = {
  let credit = [
    #title #h(1fr)
    #link("https://" + address, text(font: mono, weight: "regular", size: 12pt, fill: mint, address))
  ]
  cover(credit)[
    #place(top + center, dy: 11mm, image(drawing, width: 210mm, alt: description))
    #place(top + left, dx: 19mm, dy: 100mm)[
      #text(size: 55pt, weight: "bold", tracking: -.045em)[#lead #text(fill: rgb("#ff9260"), last)]
    ]
    #place(top + left, dx: 20mm, dy: 128mm, block(width: 170mm)[
      #set par(leading: .54em, spacing: 1.2em)
      #set text(font: serif, hyphenate: false, size: 15pt)
      #text(font: sans, weight: "bold", size: 18pt, opener)
      #v(5mm)
      #workshop
      #v(4mm)
      #experiments
      #v(6mm)
      #text(fill: mint, style: "italic", size: 17pt, invitation)
      #v(3mm)
      #text(font: sans, size: 13pt)[— #author]
    ])
  ]
}

#context if target() == "html" {
  html.elem("article", attrs: (class: "jacket back-cover"))[
    #html.elem("img", attrs: (src: drawing, alt: description))
    #html.elem("h1")[#lead #strong(last)]
    #html.elem("p", strong(opener))
    #html.elem("p", workshop)
    #html.elem("p", experiments)
    #html.elem("p", emph(invitation))
    #html.elem("p")[— #author]
    #html.elem("b")[#title #link("https://" + address, address)]
  ]
} else {
  cover-page(back-cover)
}
