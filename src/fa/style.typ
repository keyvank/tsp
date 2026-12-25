// Persian layout. All cross-references use the original edition's stable IDs.
#import "../interior.typ": plate-size, caption, listing, route-board
#import "../style.typ": ink, dark, rust, teal, mist, gray, hair, mint, mono, files, finale, front, front-art
#let face = "Vazirmatn"
#import "../style.typ" as en
#let lab = en.lab.with(lang: "fa/")
#let edition = en.edition
#let title = "ابربرنامه‌نویس"
#let author = "کیوان کامبخش"
#let names = ("پیشگفتار", "محاسبه کن!", "بشنو!", "ببین!", "فکر کن!", "اعتماد کن!", "پرواز کن!", "برای مطالعهٔ بیشتر", "واژه‌نامه")
#let subtitles = (
  "چطور کتاب را بخوانیم و آزمایش‌ها را انجام دهیم؟",
  "از یک کلید تا کامپیوتری که برنامه اجرا می‌کند",
  "ساخت موسیقی و فرستادن بیت‌ها با صدا",
  "از یک پیکسل تا دو راه برای به تصویر کشیدن یک دنیا",
  "تشخیص الگو و پیش‌بینی کلمهٔ بعدی",
  "نامه‌ها، پول و اثبات‌هایی دربارهٔ اعداد پنهان",
  "شبیه‌سازی حرکت، مدارهای الکترونیکی و ماشین‌ها",
)
#let digits(n) = str(n).clusters().map(c => "۰۱۲۳۴۵۶۷۸۹".clusters().at(int(c))).join()
#let labeltext(body, color: teal) = text(size: 9pt, fill: color, weight: "bold", body)
#let latin(body) = context {
  if target() == "html" {
    html.elem("bdi", attrs: (dir: "ltr"), body)
  } else {
    box(text(dir: ltr, lang: "en", body))
  }
}
#let trail(ch, id, body) = context {
  if target() == "html" {
    html.elem("a", attrs: (href: files.at(ch) + ".html#" + id), body)
  } else {
    let dest = query(label(id)).first().location()
    link(dest, [#body #text(size: 9pt)[(ص. #digits(dest.page()))]])
  }
}
#let plate(file, width, body) = context {
  let width = plate-size(file, width, target())
  let description = json("descriptions.json").at(file)
  let path = (if file in json("localized.json") { "assets/" } else { "../assets/" }) + file
  if target() == "html" {
    html.elem("figure", attrs: ("data-plate": file))[
      #html.elem("img", attrs: (src: path, alt: description, loading: "lazy",
        style: "width:" + str(width / 1%) + "%"))
      #html.elem("figcaption", body)
    ]
  } else {
    figure(image(path, width: width, alt: description), caption: body)
  }
}
#let soundtrack(song, artist) = context {
  if target() == "html" {
    html.elem("p", attrs: (class: "track"))[
      #strong[موسیقی این فصل] #html.elem("bdi", attrs: (dir: "ltr"))[#song — #artist]
    ]
  } else {
    block(above: 9pt, below: 17pt)[
      #labeltext[موسیقی این فصل] #h(4pt)
      #text(font: "IBM Plex Sans", lang: "en", dir: ltr, size: 9.5pt, fill: gray)[#song — #artist]
    ]
  }
}

#let cover(credit, body) = block(width: 210mm, height: 297mm, breakable: false)[
  #set text(fill: rgb("#fff8e6"), lang: "fa", dir: rtl, font: face)
  #set par(justify: false)
  #body
  #place(top + center, dy: 263mm, line(length: 170mm, stroke: 0.6pt + rgb("#50827f")))
  #place(top + center, dy: 270mm, block(width: 170mm)[
    #text(size: 16pt, weight: "bold", credit)
  ])
]

#let jacket() = cover([#author #h(1fr) #text(fill: mint, weight: "regular", size: 13pt)[ویرایش فارسی · #en.version-mark]])[
  #place(top + center, dy: 17mm, block(width: 170mm)[
    #text(font: "IBM Plex Sans", lang: "en", dir: ltr, fill: mint, size: 15pt)[The Super Programmer]
  ])
  #place(top + center, dy: 33mm, block(width: 172mm)[
    #text(size: 74pt, weight: "black", title)
  ])
  #place(top + center, dy: 69mm, block(width: 170mm)[
    #text(fill: mint, size: 21pt, front.fa.subtitle)
  ])
  #front-art("fa")
]

#let chapters = heading.where(level: 1)
#let starts = json("../starts.json").map(label)
#let stops = json("../stops.json").map(label)
#let contents() = context {
  let all = query(chapters)
  let sections = query(heading.where(level: 2))
  set par(justify: false, leading: .7em)
  text(size: 33pt, weight: "black")[فهرست]
  v(5mm)
  for (i, chapter) in all.slice(0, 7).enumerate() {
    let dest = chapter.location()
    link(dest, block(width: 100%, above: 0pt, below: 0pt,
      stroke: (top: 0.55pt + hair), inset: (y: 7mm))[
      #grid(columns: (7%, 56%, 27%, 10%), align: horizon,
        labeltext("۰" + digits(i), color: rust),
        stack(dir: ttb, spacing: 9pt,
          text(size: 19pt, weight: "black", names.at(i)),
          text(size: 9.6pt, fill: gray, subtitles.at(i))),
        image("../art/chapter-" + str(i) + ".svg", width: 100%),
        align(left, text(size: 12pt, digits(dest.page()))))
    ])
  }
  line(length: 100%, stroke: hair + .6pt)
  v(4mm)
  grid(columns: (1fr, 1fr), gutter: 10mm, ..(7,8).map(i => {
    let dest = all.at(i).location()
    link(dest, block(width: 100%)[
      #text(size: 13pt, weight: "bold", names.at(i)) #h(1fr)
      #text(fill: teal, digits(dest.page()))
    ])
  }))
  v(1fr)
  labeltext[فهرست تفصیلی فصل‌ها در سه صفحهٔ بعد آمده است.]
  for group in ((1, 2), (3, 4), (5, 6)) {
    pagebreak()
    labeltext[فهرست تفصیلی  /  فصل‌های #digits(group.first()) و #digits(group.last())]
    h(1fr)
    text(size: 9.5pt, fill: teal, "+ شروع مستقل    • مکث پس از بخش")
    v(8mm)
    grid(columns: (1fr, 1fr), gutter: 9mm, ..group.map(i => {
      let start = all.at(i).location()
      let end = all.at(i+1).location().page()
      labeltext("فصل " + digits(i), color: rust)
      v(5pt)
      link(start, text(size: 21pt, weight: "black", names.at(i)))
      v(5mm)
      set text(size: 10.1pt)
      set par(leading: 5.2pt, spacing: 0pt)
      for s in sections {
        let loc = s.location()
        if start.page() <= loc.page() and loc.page() < end {
          link(loc, block(breakable: false, width: 100%, spacing: 0pt, inset: (y: 4.8pt),
              stroke: (top: hair + .35pt))[
            #grid(columns: (1fr, 22pt), [#if s.label in starts { text(fill: teal, weight: "bold", "+ ") }#s.body#if s.label in stops { text(fill: rust, " •") }],
              align(left, text(fill: teal, size: 9pt, digits(loc.page()))))
          ])
        }
      }
    }))
    if group.first() == 1 {
      v(1fr)
      text(size: 9pt, fill: teal)[*پنج ثانیه نُت لا:* در `examples/2` اجرا کنید: `python3 music.py > music.raw` و `python3 save.py` \
        صدا را کم کنید و `music.wav` را باز کنید. \
        *چهار پیکسل:* در `examples/3` دستور `python3 pictures.py` را اجرا کنید و `four.ppm` را بزرگ کنید.]
    }
  }
}

#let typeset(body) = {
  set document(title: title, author: author, description: "ویرایش فارسی · " + en.edition)
  set text(font: face, size: 11.6pt, fill: ink, lang: "fa", dir: rtl, hyphenate: false)
  set par(justify: true, leading: .89em, spacing: 1.24em)
  set page(paper: "a4", binding: right, margin: (inside: 32mm, outside: 28mm, top: 24mm, bottom: 25mm))
  en.cover-page(jacket())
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
        set text(fill: gray, size: 8.8pt)
        set par(justify: false)
        if calc.odd(n) {
          labeltext(if index in range(1,7) { "فصل " + digits(index) + "  /  " + names.at(index) } else { names.at(index) })
          h(1fr)
          if continued { labeltext[ادامهٔ کد] } else { section }
        } else {
          labeltext(title)
          h(1fr)
          if continued { labeltext[ادامهٔ کد] } else { author }
        }
        v(4pt)
        line(length: 100%, stroke: hair + .55pt)
      }
    },
    footer: context {
      let n = here().page()
      set text(size: 10pt, fill: ink)
      if calc.odd(n) { h(1fr) }
      if calc.even(n) { digits(n); h(7pt) }
      box(width: 18pt, height: 2pt, fill: teal, baseline: 2pt)
      if calc.odd(n) { h(7pt); digits(n) }
    },
  )
  show chapters: set heading(numbering: n => if n > 1 and n <= 7 { digits(n - 1) })
  show chapters: it => context {
    let i = counter(heading).at(it.location()).first() - 1
    counter(figure.where(kind: image)).update(0)
    block(width: 100%, above: 0pt, below: 11pt)[
      #labeltext(if i == 0 { "پیشگفتار" } else if i > 6 { "پیوست" } else { "فصل " + digits(i) }, color: rust)
      #v(6mm)
      #text(size: if i == 0 or i > 6 { 34pt } else { 45pt }, weight: "black", it.body)
      #v(8mm)
      #if i <= 6 { image("../art/chapter-" + str(i) + ".svg", width: 100%) } else {
        line(length: 100%, stroke: hair + 1pt)
      }
    ]
  }
  show heading.where(level: 2): it => {
    if it.label in starts { pagebreak(weak: true) }
    block(above: 20pt, below: 12pt, sticky: true)[
      #set par(justify: false, leading: .75em)
      #text(weight: "black", size: 17pt, fill: teal, it.body)
    ]
  }
  show heading.where(level: 3): it => block(above: 16pt, below: 10pt, sticky: true)[
    #set par(justify: false, leading: .75em)
    #text(weight: "bold", size: 13.5pt, fill: ink, it.body)
  ]
  show emph: it => text(weight: "bold", it.body)
  show link: set text(fill: teal)
  set list(marker: text(fill: rust)[•], spacing: .55em)
  set enum(numbering: n => digits(n) + ".", spacing: .55em)
  set raw(theme: "../ink.tmTheme", tab-size: 4)
  show raw: set text(font: mono, size: .92em, dir: ltr, lang: "en", ligatures: false, fill: dark)
  show raw.where(block: true): listing
  show quote.where(block: true): set text(dir: ltr, lang: "en", font: "Source Serif 4", size: 10pt)
  set figure(gap: 10pt)
  show figure: set block(above: 17pt, below: 17pt)
  show figure.caption: it => context {
    let n = counter(heading).at(it.location()).first() - 1
    let k = counter(figure.where(kind: image)).at(it.location()).first()
    align(right, caption("شکل " + digits(n) + "٫" + digits(k), it.body, rtl: true))
  }
  set table(inset: (x: 9pt, y: 5pt), align: center + horizon,
    stroke: (x,y) => if y == 0 { (bottom: 1.3pt + teal) } else { (bottom: .35pt + hair) },
    fill: (x,y) => if y == 0 { dark } else if calc.odd(y) { mist })
  show table: set text(size: 10.1pt)
  show table: it => align(center, block(breakable: false, it))
  show table.cell.where(y: 0): set text(fill: white, weight: "bold")
  show math.equation: set text(lang: "en", dir: ltr)
  show math.equation.where(block: true): set block(above: 11pt, below: 11pt)
  body
}
