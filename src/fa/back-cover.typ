#import "style.typ": cover, mint, title, author
#import "../style.typ": cover-page

#let drawing = "../art/bits-to-orbits.svg"
#let description = "خطی سبز به شکل پالس دیجیتال شروع می‌شود، به موج صدا تبدیل می‌شود و در ادامه مدار گردش به دور سیاره‌ای مسی‌رنگ را رسم می‌کند."
#let lead = [آزمایشگاه]
#let last = [من]
#let opener = [ممکن است ترانزیستور کم بیاورم. حتی ممکن است چندتایی را بسوزانم. \ ولی تا حالا پرانتز کم نیاورده‌ام!]
#let workshop = [
  بچه که بودم، برای تفریح کیت‌های الکترونیکی را سر هم می‌کردم. می‌دانستم هویه به چه دردی می‌خورد. ولی هرچه فکر می‌کردم نمی‌فهمیدم چطور می‌شود با تایپ کردن چند تا علامت عجیب‌وغریب روی صفحه، یک ربات را به حرکت درآورد.
]
#let experiments = [
  همان علامت‌ها شدند تکه‌های لگوی من. این هم آزمایشگاهی که پولم به آن می‌رسید: چند برنامهٔ پایتون که با آن‌ها می‌توانید مدارهای یک کامپیوتر را به هم وصل کنید، رادیویی را روی موج دلخواهتان تنظیم کنید و موشکی را به زمین برگردانید.
]
#let invitation = [ترانزیستور لازم دارید؟ یکی تایپ کنید. سیاره چطور؟ قیمتش همان است!]
#let address = "keyvan.me/tsp"

#let back-cover = {
  let credit = [
    #title #h(1fr)
    #link("https://" + address, text(dir: ltr, weight: "regular", size: 12pt, fill: mint, address))
  ]
  cover(credit)[
    #place(top + center, dy: 11mm, image(drawing, width: 210mm, alt: description))
    #place(top + center, dy: 99mm, block(width: 170mm)[
      #align(right, text(weight: "black", size: 48pt)[#lead #text(fill: rgb("#ff9260"), last)])
    ])
    #place(top + center, dy: 128mm, block(width: 170mm)[
      #set align(right)
      #set par(leading: .75em, spacing: 1.2em)
      #set text(size: 13.6pt)
      #text(weight: "black", size: 16pt, opener)
      #v(4mm)
      #workshop
      #v(3mm)
      #experiments
      #v(5mm)
      #text(fill: mint, size: 14.6pt, invitation)
      #v(2mm)
      #text(size: 12pt)[— #author]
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
