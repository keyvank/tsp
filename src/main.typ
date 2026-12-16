#import "style.typ": typeset
#show: typeset

#include "0-preface.typ"
#pagebreak()
#include "1-compute.typ"
#pagebreak()
#include "2-hear.typ"
#pagebreak()
#include "3-see.typ"
#pagebreak()
#include "4-think.typ"
#pagebreak()
#include "5-trust.typ"
#pagebreak()
#include "6-fly.typ"
#pagebreak()
#include "7-reading.typ"
#pagebreak()
#include "8-glossary.typ"

// Keep the outside back on the reverse of the last sheet.
#set page(header: none, footer: none)
#pagebreak(weak: true, to: "even")
#include "back-cover.typ"
