// title_page.typ

#let titlepage(
  work_type: "Отчет",
  work_number: "...",
  subject: "...",
  department_short: "...",
  department_full: "...",
  group: "БАСО-03-23",
  student: "Семенов Я.М.",
  teacher: "...",
  city: "Москва",
  year: "2026",
  course: "3",
  logo: image("./img/logo.png", width: 15%)
) = {
  set text(
    font: "Times New Roman",
    size: 14pt
  )

  align(center+top)[ 
    #figure(
      logo
    )

    МИНОБРНАУКИ РОССИИ \
    Федеральное государственное бюджетное образовательное учреждение \
    высшего образования \
    #[
      #set text(weight: "bold")
    «МИРЭА – Российский технологический университет» \
    ]
    #[
      #set text(font: "Times New Roman", weight: "bold", size: 16pt)
      РТУ МИРЭА\ \
    ]
    Кафедра #department_short \ 
    «#department_full» \ \ 
  ]

  place(center+horizon)[
    #[
      #set text(
        font: "Times New Roman",
        weight: "bold",
        size: 22pt
      )
      #work_type
    ] \ 
    по выполнению практической работы №#work_number \
    по дисциплине «#subject» \ \
  ]

  align(right+bottom, block[
    #set align(left)
      Выполнил:\
      Студент #course курса\
      Группа: #group\
      ФИО: #student\
      Проверил: \
      #teacher
  ]) 
  align(center+bottom)[Москва, #year]

  pagebreak()
}
