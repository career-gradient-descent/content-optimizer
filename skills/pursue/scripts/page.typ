// The page. Content comes from one YAML file; everything about how it looks is here.
// After Jake Gutierrez's LaTeX resume (MIT), github.com/jakegut/resume.
//
// A file with a `body` is a letter: name, links, date, to, body, close.
// Any other is a resume: name, links, keywords, then sections in the order written.
// Either may set `paper`, such as us-letter; it is a4 otherwise.
// A section takes its layout from its shape, so any heading works:
//   text             a paragraph
//   list of text     a paragraph each
//   label: text      labelled rows
//   list of entries  title, url, dates, subtitle, subtitle_url, location, about, bullets
// Text may contain [links](https://example.com), **bold** and *italic*.
// An unknown or empty field stops the render.

#let data = yaml(sys.inputs.data)
#let letter = "body" in data or "to" in data
#let settings = ("name", "links", "keywords", "paper")
#let entry-fields = ("title", "url", "dates", "subtitle", "subtitle_url", "location", "about", "bullets")

#let check(where, value, fields, needs) = {
  for key in value.keys() {
    assert(key in fields, message: where + ": there is no field \"" + key + "\". Fields: " + fields.join(", "))
  }
  assert(needs in value, message: where + ": needs \"" + needs + "\"")
  for (key, item) in value {
    assert(item != none, message: where + ": \"" + key + "\" is empty")
  }
}

#assert(type(data) == dictionary and "name" in data, message: "needs \"name\"")
#if letter { check("letter", data, settings + ("date", "to", "body", "close"), "body") }

// ---- look ----

#let small = 10pt
#set document(title: data.name + if letter { ", letter" } else { ", resume" }, author: data.name, keywords: data.at("keywords", default: ()), date: none)
#set page(paper: data.at("paper", default: "a4"), margin: if letter { 1in } else { (x: 50% - 3.75in, y: 0.5in) }) // lines are 7.5in on any paper
#set text(font: "New Computer Modern", size: 10.95pt)
#set par(leading: 0.56em, spacing: 0.9em)
#set list(marker: text(1.25em, baseline: -0.04em)[•], indent: 0.16in, body-indent: 0.06in, spacing: 0.52em)
#show link: set text(fill: rgb(0, 80, 155))
#show regex("\S*\w-\w\S*"): box // a word broken at its hyphen loses the hyphen when a parser reads it
#show heading: it => block(above: 15pt, below: 8pt, width: 100%, sticky: true, stroke: (bottom: 0.4pt), inset: (bottom: 3.5pt), text(12pt, weight: "regular", smallcaps(it.body)))

// ---- text ----

#let quotes(s) = s.replace(regex("(^|[\s(\[])'"), m => m.captures.at(0) + "‘").replace("'", "’").replace(regex("(^|[\s(\[])\""), m => m.captures.at(0) + "“").replace("\"", "”")

#let rich(value) = {
  let s = str(value)
  let at = 0
  for m in s.matches(regex("\[([^\]]+)\]\(((?:[^()\s]|\([^()]*\))+)\)|\B\*\*(.+?)\*\*\B|\B\*(\S.*?)\*\B")) {
    let (label, url, bold, italic) = m.captures
    quotes(s.slice(at, m.start))
    if label != none { link(url, rich(label)) } else if bold != none { strong(rich(bold)) } else { emph(rich(italic)) }
    at = m.end
  }
  quotes(s.slice(at))
}

#let linked(value, url) = if url == none { rich(value) } else { link(url, rich(value)) }

// ---- layout ----

#let row(main, side) = pad(right: 0.08in, grid(columns: (1fr, auto), column-gutter: 1em, main, side))

#let entry(e, title-size) = block(above: 12pt, below: 12pt, inset: (left: 0.15in), {
  let title = text(title-size, strong(linked(e.title, e.at("url", default: none))))
  let under = if "subtitle" in e { emph(linked(e.subtitle, e.at("subtitle_url", default: none))) }
  let about = if "about" in e { emph(rich(e.about)) }
  let joined(..parts) = parts.pos().filter(part => part != none).join[ | ]
  let dates = str(e.at("dates", default: ""))
  block(sticky: true, below: 6.5pt, if under != none or "location" in e {
    row(title, dates)
    v(-3.5pt)
    set text(small)
    row(joined(under, about), emph(str(e.at("location", default: ""))))
  } else {
    set text(small)
    row(joined(title, about), text(10.95pt, dates))
  })
  set text(small)
  if "bullets" in e { pad(right: -4pt, list(..e.bullets.map(rich))) }
})

#let section(name, value) = {
  assert(value not in (none, "", (), (:)), message: name + " is empty")
  heading(name)
  let first = if type(value) == array { value.first() }
  if type(value) == str { rich(value) }
  else if type(first) == dictionary {
    let title-size = if value.any(e => "subtitle" in e) { 10.95pt } else { small }
    let used = ("url", "dates", "subtitle_url", "location", "about").filter(field => value.any(e => field in e))
    for e in value {
      check(name, e, entry-fields, "title")
      assert(type(e.at("bullets", default: ())) == array, message: name + ": \"bullets\" is a list")
      assert("subtitle_url" not in e or "subtitle" in e, message: name + ": \"subtitle_url\" needs \"subtitle\"")
      entry(e, title-size)
      let lacks = used.filter(field => field not in e)
      if lacks != () [#metadata(name + ", " + str(e.title) + ": no " + lacks.join(", ") + ", though its neighbours have one") <note>]
    }
  } else {
    set text(small)
    pad(left: 0.15in, if type(value) == dictionary {
      value.pairs().map(((label, text)) => [#strong(label): #rich(text)]).join(linebreak())
    } else {
      value.map(line => block(above: 0.75em, below: 0.75em, rich(line))).join()
    })
  }
}

#align(center, {
  text(24.9pt, weight: "bold", data.name)
  if "links" in data {
    v(-17pt)
    text(small, data.links.pairs().map(((label, url)) => box(link(url, label))).join[ | ])
  }
})

#if letter {
  set par(leading: 0.65em, spacing: 1.2em)
  v(1em)
  for key in ("date", "to") {
    if key in data { par(rich(data.at(key))) }
  }
  for paragraph in data.body.trim().split(regex("\n\s*\n")) {
    par(rich(paragraph.replace("\n", " ")))
  }
  par(data.at("close", default: "Kind regards,") + linebreak() + data.name)
} else {
  for (name, value) in data {
    if name not in settings { section(name, value) }
  }
}

#context [#metadata(str(counter(page).final().first()) + " page(s), the last " + str(calc.round(100 * (here().position().y / page.height))) + "% full") <note>]
