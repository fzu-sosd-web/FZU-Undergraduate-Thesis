// 福州大学本科生毕业设计（论文）非官方模板。版式取自同仓库 LaTeX 源码。
// 页面尺寸、字体和章级计数集中在这里，论文内容在 main.typ。
#let song = ("Times New Roman", "SimSun")
#let hei = ("Times New Roman", "SimHei")
#let english-title = "Arial"
#let sheet = (top: 25mm, bottom: 20mm, left: 25mm, right: 20mm)

#let cover(kind, title, subtitle, author, student-id, college, major, grade, date) = page(
  paper: "a4",
  margin: 0pt,
  header: none,
  footer: none,
  numbering: none,
)[
  #set text(font: song, size: 14pt)
  #set par(first-line-indent: 0pt, spacing: 0pt)
  #place(top + center, dy: 41mm)[
    #stack(dir: ltr, spacing: 19.6pt, ..range(1, 5).map(n =>
      image("assets/fzu" + str(n) + ".pdf", height: 18.5mm)
    ))
  ]
  #place(top + center, dx: 24pt, dy: 85.5mm, text(26pt, stroke: 0.65pt, kind))
  #let row(y, label, value) = {
    place(top + left, dx: 130pt, dy: y - 16pt, label)
    place(top + left, dx: 210pt, dy: y - 16pt, box(width: 267pt, align(center, if y < 400pt { text(font: hei, size: 16pt, value) } else { value })))
    place(top + left, dx: 210pt, dy: y, line(length: 267pt, stroke: 1pt))
  }
  #row(329.1pt, [题#h(31pt)目：], title)
  #row(370.4pt, [], subtitle)
  #row(410.2pt,   [姓#h(31pt)名：], author)
  #row(455.9pt, [学#h(31pt)号：], student-id)
  #row(501.7pt, [学#h(31pt)院：], college)
  #row(547.5pt,   [专#h(31pt)业：], major)
  #row(593.2pt, [年#h(31pt)级：], grade)
  #for (y, label) in ((635.1pt, "校内指导教师"), (680.9pt, "校外指导教师")) {
    place(top + left, dx: 127pt, dy: y - 16pt, [#label：])
    place(top + left, dx: 238.5pt, dy: y, line(length: 178pt, stroke: 1pt))
    place(top + left, dx: 428.6pt, dy: y - 16pt, [（签名）])
  }
  #place(top + center, dx: 64pt, dy: 722.6pt, date)
]

#let chapter-number(..nums) = {
  let parts = nums.pos()
  if parts.len() == 1 { [第#parts.first()章] }
  else { parts.map(str).join(".") }
}

#let item-number(n) = context [#counter(heading).get().first()-#n]

#let definitions = counter("definition")
#let definition(body) = {
  definitions.step()
  context [*定义 #counter(heading).get().first().#definitions.display()*　#body]
}

#let end-heading(body) = {
  pagebreak(weak: true)
  heading(level: 1, numbering: none, body)
}

#let thesis(
  kind: [本科生毕业设计（论文）],
  title: [], subtitle: [], title-en: [],
  author: [], student-id: [], college: [], major: [], grade: [], date: [],
  abstract-zh: [], abstract-en: [], keywords-zh: (), keywords-en: (),
  body,
) = {
  let full-title = [#title#subtitle]
  set document(title: full-title, author: author)
  set text(font: song, size: 12pt, lang: "zh", region: "CN")
  set par(justify: true)
  set page(paper: "a4", margin: sheet, header-ascent: 23%, footer-descent: 40%)
  cover(kind, title, subtitle, author, student-id, college, major, grade, date)

  // 12 磅字框加 8 磅行间距，正文基线相距 20 磅。
  set text(top-edge: 0.75em, bottom-edge: -0.25em)
  set par(leading: 8pt, spacing: 8pt)
  set page(numbering: "I", footer: context align(center, text(10.5pt, counter(page).display("I"))))
  counter(page).update(1)
  {
    show heading: set align(center)
    show heading: set block(above: 39pt, below: 19.5pt)
    show heading: set text(font: hei, size: 14pt, weight: "bold")
    align(center, text(font: hei, size: 18pt, top-edge: 15pt, full-title))
    heading(level: 1, numbering: none)[摘#h(0.25em)要]
    set par(first-line-indent: (amount: 2em, all: true))
    abstract-zh
  }
  parbreak()
  v(16pt)
  text(font: hei)[关键词：#keywords-zh.join("，")]
  pagebreak()
  {
    show heading: set align(center)
    show heading: set block(above: 40pt, below: 15.5pt)
    show heading: set text(font: english-title, size: 14pt, weight: 900)
    set text(lang: "en", hyphenate: false)
    set par(leading: 4pt, spacing: 4pt)
    align(center, text(font: english-title, size: 15pt, weight: 900, title-en))
    heading(level: 1, numbering: none)[Abstract]
    set par(first-line-indent: (amount: 24pt, all: true))
    abstract-en
  }
  parbreak()
  v(12pt)
  text(font: english-title, weight: 900)[Key words: #keywords-en.join(", ")]

  // 目录不印页码，正文另起序号。
  set page(numbering: none, footer: none)
  align(center, text(font: hei, size: 18pt)[目#h(1em)录])
  v(10pt)
  {
    set par(leading: 8pt, spacing: 8pt)
    set outline.entry(fill: repeat[·#h(0.35em)])
    show outline.entry: it => block(inset: (right: 12pt), it)
    outline(title: none, depth: 4, indent: level => (0pt, 18pt, 24pt, 36pt).at(level, default: 36pt))
  }

  set page(
    numbering: "1",
    header: context {
      set text(font: song, size: 10.5pt)
      let n = here().page() - query(<body-start>).first().location().page() + 1
      stack(spacing: 4pt,
        align(center, if calc.odd(n) { full-title } else { [福州大学#kind] }),
        line(length: 100%, stroke: 1pt),
      )
    },
    footer: context align(center, text(size: 9pt, counter(page).display("1"))),
  )
  counter(page).update(1)
  [#metadata("main") <body-start>]
  set par(first-line-indent: (amount: 24pt, all: true), leading: 8pt, spacing: 8pt)
  set heading(numbering: chapter-number)
  show strong: set text(stroke: 0.023em)
  show heading: set par(first-line-indent: 0pt)
  show heading: set text(font: hei, weight: "regular")
  show heading.where(level: 1): set align(center)
  show heading.where(level: 1): set text(size: 18pt, top-edge: 15pt)
  show heading.where(level: 1): set block(above: 0pt, below: 33.5pt)
  show heading.where(level: 2): set text(size: 16pt)
  show heading.where(level: 2): set block(above: 5pt, below: 25pt)
  show heading.where(level: 3): set text(size: 15pt)
  show heading.where(level: 3): set block(above: 5.75pt, below: 19.25pt)
  show heading.where(level: 3): it => pad(left: 24pt, it)
  show heading.where(level: 4): set text(size: 12pt)
  show heading.where(level: 4): set block(above: 8pt, below: 14pt)
  show heading.where(level: 4): it => pad(left: 24pt, it)
  show heading.where(level: 1): it => {
    if it.numbering != none {
      pagebreak(weak: true)
      definitions.update(0)
      counter(figure.where(kind: image)).update(0)
      counter(figure.where(kind: table)).update(0)
      counter(math.equation).update(0)
    }
    it
  }
  set figure(numbering: item-number, gap: 13pt)
  show figure: set block(above: 26pt, below: 26pt)
  show figure: set par(first-line-indent: 0pt, leading: 5pt)
  show figure: set text(size: 10.5pt)
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.where(kind: image): set block(below: 30.5pt)
  set figure.caption(separator: [#h(0.55em)])
  set table(stroke: none, inset: (x: 18pt, y: 3.85pt), align: center + horizon)
  show math.equation.where(block: true): set block(above: 28pt, below: 29pt)
  set math.equation(numbering: n => [公式（#item-number(n)）])
  // 跨章引用以目标所在的章为准，避免用引用处的章号。
  show ref: it => {
    let target = it.element
    if target != none and target.func() in (figure, math.equation) and it.supplement == auto {
      let loc = target.location()
      let chapter = counter(heading).at(loc).first()
      if target.func() == math.equation {
        let n = counter(math.equation).at(loc).first()
        link(loc)[公式（#(chapter)-#n）]
      } else {
        let n = target.counter.at(loc).first()
        link(loc)[#target.supplement~#(chapter)-#n]
      }
    } else {
      it
    }
  }
  show bibliography: set text(size: 10.5pt)
  show bibliography: set par(first-line-indent: 0pt, leading: 6.5pt, spacing: 9.5pt)
  show bibliography: set block(spacing: 9.5pt)
  body
}
