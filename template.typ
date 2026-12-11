// Layout of the CV. The content is in cv.typ.
//
// Each section opens with its name between two hairlines. Under it, every entry is a two-column
// row: the date in a narrow left column, everything else in the wide right one. Grouping comes
// from space: wide gaps between sections, narrower between entries, narrowest inside an entry.

// Colours: near-black ink, one grey for secondary text, one accent for section labels and bullets.
#let ink = rgb("#15171c")
#let muted = rgb("#6b7079")
#let accent = rgb("#b4361e")

#let sans = "IBM Plex Sans"
#let mono = "IBM Plex Mono"

// Plex's Medium and SemiBold files name themselves as families of their own, so a weight alone
// does not reach them; these pick the file.
#let medium(body) = text(font: "IBM Plex Sans Medm", body)
#let semibold(body) = text(font: "IBM Plex Sans SmBld", body)

// The grid: the date column and the gap after it. The date column fits "2026–present" in `meta`.
#let date-width = 20mm
#let gutter = 5mm
#let rule = 0.5pt + rgb("#c4c7cc")

// Vertical rhythm.
#let section-gap = 5.5mm
#let entry-gap = 3.8mm

// Small grey monospace text: dates, technologies, contact details.
#let meta(body) = text(font: mono, size: 7.5pt, fill: muted, tracking: 0.02em, body)

// A middle dot with room on both sides, to separate items on one line.
#let dot = text(fill: muted)[#h(0.45em)·#h(0.45em)]

// A section: a short rule over the date column, the name where the entry titles start, a long
// rule to the right edge; then the entries. The rules are raised to the middle of the capitals.
#let section(title, body) = {
  v(section-gap, weak: true)
  block(below: 2.8mm, sticky: true, {
    let hairline(width) = box(width: width, move(dy: -2.4pt, line(length: 100%, stroke: rule)))
    hairline(date-width)
    h(gutter)
    semibold(text(size: 7.5pt, fill: accent, tracking: 0.14em, upper(title)))
    h(0.8em)
    hairline(1fr)
  })
  body
}

// A surname in small capitals: the first letter as written, the rest as capitals at the height
// of a lowercase x. Plex has no small-caps glyphs (no `smcp` feature), so they are made by
// scaling capitals down; a hairline stroke in the text's own colour gives back the stem weight
// that the scaling takes away.
#let surname(name) = {
  let cs = name.clusters()
  cs.first()
  context text(
    size: 0.78em,
    tracking: 0.04em,
    stroke: text.fill + 0.01em,
    upper(cs.slice(1).join()),
  )
}

// An entry: the date in the left column, then in the right column the title (and optional
// technologies), an optional grey detail line, and an optional body passed as a trailing
// content block. One kind of fact per slot:
//   tech   technologies, on the title line
//   place  where: institution, lab or city
//   who    the people involved, with their relation ("supervised by …", "team of four")
//   note   anything else short: a grade, how selective it was
// place, who and note share the grey detail line, in that order.
#let entry(title, date: none, tech: none, place: none, who: none, note: none, ..body) = {
  let body = body.pos().at(0, default: none)
  let details = (place, who, note).filter(x => x != none)
  // The block is indented by the date column; the date is pulled back into it on the title's
  // own line, so the two share a baseline.
  block(width: 100%, below: entry-gap, above: 0pt, breakable: false, inset: (left: date-width + gutter), {
    h(-(date-width + gutter))
    box(width: date-width + gutter, if date != none { meta(date) })
    semibold(text(size: 9.5pt, title))
    if tech != none { h(0.7em); meta(tech) }
    if details.len() > 0 {
      v(1.4mm, weak: true)
      text(size: 8.5pt, fill: muted, details.join([ #dot ]))
    }
    if body != none {
      v(2mm, weak: true)
      body
    }
  })
}

// Labelled lines, for skills: the label in the date column, the value in the right column.
// Unbreakable, so a page break never splits it.
#let facts(..pairs) = block(breakable: false, grid(
  columns: (date-width, 1fr),
  column-gutter: gutter,
  row-gutter: 2.6mm,
  ..pairs.pos().map(((k, v)) => (medium(k), v)).flatten(),
))

// Icons for the contact line, drawn as SVG so they need no icon font.
#let icon(svg) = box(baseline: 0.12em, image(bytes(svg), height: 0.8em))
#let envelope = icon(`<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 18"><g fill="none" stroke="#6b7079" stroke-width="1.8" stroke-linejoin="round"><rect x="1" y="1" width="22" height="16" rx="1.5"/><path d="M1.5 2l10.5 8.5 10.5-8.5"/></g></svg>`.text)
#let code = icon(`<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 18"><g fill="none" stroke="#6b7079" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M7 3L1.5 9 7 15M17 3l5.5 6-5.5 6M14 1.5l-4 15"/></g></svg>`.text)
#let globe = icon(`<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 18"><g fill="none" stroke="#6b7079" stroke-width="1.8" stroke-linecap="round"><circle cx="12" cy="9" r="7.8"/><ellipse cx="12" cy="9" rx="3.4" ry="7.8"/><path d="M4.4 6.5h15.2M4.4 11.5h15.2"/></g></svg>`.text)

// The document.
#let cv(given: "", family: "", tagline: none, contacts: (), body) = {
  set document(title: given + " " + family + " — Curriculum Vitae", author: given + " " + family)
  set page(
    paper: "a4",
    margin: (left: 24mm, right: 24mm, top: 13mm, bottom: 12mm),
    // Page numbers only when there is more than one page.
    footer: context if counter(page).final().first() > 1 {
      set align(right)
      meta(counter(page).display("1 / 1", both: true))
    },
  )
  set text(font: sans, size: 9pt, fill: ink, lang: "en", hyphenate: false, number-type: "lining")
  set par(leading: 0.6em, spacing: 0.9em, justify: false)
  set list(
    marker: move(dy: 1.8pt, square(size: 2.6pt, fill: accent)),
    indent: 0pt,
    body-indent: 0.75em,
    spacing: 0.7em,
  )
  set strong(delta: 200)
  show link: set text(fill: ink)

  // Header: name, optional tagline and contacts, centred.
  align(center, {
    block({
      set text(size: 25pt, tracking: -0.01em)
      text(weight: "light", given)
      h(0.3em)
      text(weight: "light", surname(family))
    })
    v(3.2mm, weak: true)
    if tagline != none { text(size: 9.5pt, fill: muted, tagline); v(2.4mm, weak: true) }
    meta(contacts.join(dot))
  })
  v(3mm)

  body
}
