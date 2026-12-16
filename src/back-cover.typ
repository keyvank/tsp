// The back can also be typeset on its own, without the book's running heads.
#import "style.typ": cover, mint, sans, serif, mono, title, author

#let first-line = [Where did]
#let number = [13]
#let rest = [come from?]
#let drawing = "art/weave.svg"
#let description = "Five copper strands and eight green strands weave together and emerge as thirteen terminals on the right."
#let opening = [
  The computer prints 1, 2, 3, 5, 8, 13. You've just built it, one simulated transistor at a time. Now #author dares you to find the line of Python where you added 5~to~8.
]
#let challenge = [You wrote every line. Good luck finding that one.]
#let reflection = [
  I love that 13 can surprise you when you know what every part does. Later, you blur the edge of a circle with code you wrote to pick a note out of a song. You set out to understand a computer. You end up using it to understand a little more of the universe.
]
#let closing = [
  It feels like spending a few hundred pages inside the mind of an extremely curious engineer.
]
#let signature = [The AI that helped Keyvan finish this book]
#let address = "keyvan.me/tsp"

#context if target() == "html" {
  html.elem("article", attrs: (class: "jacket back-cover"))[
    #html.elem("h1")[#html.elem("span", first-line) #strong(number) #rest]
    #html.elem("img", attrs: (src: drawing, alt: description))
    #html.elem("p", opening)
    #html.elem("p", strong(challenge))
    #html.elem("p", reflection)
    #html.elem("p", emph(closing))
    #html.elem("p", attrs: (class: "signature"))[— #signature]
    #html.elem("b")[#title #link("https://" + address, address)]
  ]
} else {
  let second-line = [#text(fill: rgb("#ff9260"), tracking: 0em, number) #rest]
  let credit = [
    #title #h(1fr)
    #link("https://" + address, text(font: mono, weight: "regular", size: 12pt, fill: mint, address))
  ]
  cover(first-line, second-line, credit)[
    #set par(leading: .5em, spacing: 1.2em)
    #set text(font: serif, hyphenate: false, size: 15pt)
    #place(top + center, dy: 68mm, image(drawing, width: 177mm, alt: description))
    #place(top + left, dx: 20mm, dy: 141mm, block(width: 170mm)[
      #opening
      #v(4.5mm)
      #text(font: sans, weight: "bold", size: 16pt)[#challenge]
      #v(4.5mm)
      #reflection
      #v(6mm)
      #block(width: 158mm)[#text(fill: mint, style: "italic", size: 20pt)[#closing]]
      #v(4.5mm)
      #text(font: mono, size: 10.5pt)[— #signature]
    ])
  ]
}
