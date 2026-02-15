// template.typ
// Вынесите сюда все #set / #show и вспомогательные макросы.
// Использование:
//   #import "template.typ": apply_template, h1, h2, task, code, img

#let chapter_counter = counter("chapter")
#let figure_counter = counter("figure")

#let apply_template(body) = {
  // Глобальные настройки документа
  set text(
    font: "Times New Roman",
    size: 14pt
  )

  set page(
    margin: 42pt,
    numbering: "1"
  )

  set par(
    spacing: 1.5em,
    first-line-indent: 2em,
    justify: true,
    leading: 1em
  )

  set list(
    marker: ([•], [▶]),
    indent: 1em,
    body-indent: 1em,
    spacing: 1em
  )

  set enum(
    indent: 1em,
    body-indent: 1em,
    spacing: 1em,
    full: true
  )
    // Форматирование для заголовка уровня 1
  show heading.where(level: 1): it => {
      chapter_counter.step()
      counter("figure").update(0)
      
      set text(
        font: "Times New Roman",
        size: 18pt,
        weight: "bold"
      )
      
      align(center)[
        #block(
          width: 80%,
          [#it.body \ ]
        )
      ]
  }
    
  // Форматирование для заголовка уровня 2
  show heading.where(level: 2): it => {
      set par(
        spacing: 1.5em,
        first-line-indent: 0em
      )
      set text(
        font: "Times New Roman",
        size: 14pt,
        weight: "bold"
      )
      
      [#it.body \ ]
  }
  body
}

//
// Утилиты / повторяемые блоки
//

#let h1(body) = {
  chapter_counter.step()
  figure_counter.update(0)
  set text(
    font: "Times New Roman",
    size: 18pt,
    weight: "bold"
  )
  align(center)[
    #block(width: 80%)[#body \ ]
  ]
}

#let h2(body) = {
  set par(
    spacing: 1.5em,
    first-line-indent: 0em
  )
  set text(
    font: "Times New Roman",
    size: 14pt,
    weight: "bold"
  )
  [#body \ ]
}

#let task(body) = {
  box(fill: rgb("d6f3ff"), inset: 1em, width: 100%, radius: 7pt)[
    #body
  ]
}

#let code(body) = {
  set text(
    // font: "Source Code Pro",
    size: 10pt,
  )
  box(fill: rgb("#e7eaec"), inset: 1em, width: 100%, radius: 7pt)[
    #body
  ]
}

#let img(body, path: image("./img/logo.png", width: 10%), num: "0") = {
  figure_counter.step()

  context {
    let chapter_num = chapter_counter.get().first()
    let figure_num = figure_counter.get().first()

    box(
      width: 100%,
      [
        #align(center)[
          #path
        ]
        #align(center)[
          #set text(size: 14pt)
          #if num != "0" [
            Рисунок #num - #body
          ] else [
            Рисунок #chapter_num.#figure_num - #body
          ]
        ]
      ]
    )
  }
}



