#import "cuc-slides.typ": *

#show: cuc-slides

// 01 — cover -------------------------------------------------
#title-slide(
  title: [中国传媒大学\ 演示模板],
  subtitle: [CUC PRESENTATION TEMPLATE],
  author: [汇报人姓名],
  affiliation: [中国传媒大学 · 学院名称],
  date: [2026 年 12 月],
)

// 02 — table of contents -------------------------------------
#toc-slide(
  entries: (
    [第一章 · 章节标题],
    [第二章 · 章节标题],
    [第三章 · 章节标题],
    [结语 · 讨论],
  ),
  active: 0,
  title: [Table of Contents],
  subtitle: [CUC · 2026],
)

// 03 — statement page ----------------------------------------
#slide()[
  #block(width: 92%)[
    #set par(leading: 0.72em, spacing: 0.82em)
    #text(size: 16.2pt)[
      此处为正文占位文本，用于检验单栏版式的行长、行距与阅读灰度。模板沿用 College Beamer 的白色纸面、酒红标题与大面积留白，正文使用 Linux Libertine 与宋体，公式使用 New Computer Modern Math，以保持统一的衬线气质。
    ]
    #v(6pt)
    #text(size: 16.2pt)[
      第二段用于展示连续段落的节奏。单栏正文的字号大于双栏页，适合放置一段完整的论述、引言或方法说明。正文左对齐，不强制两端对齐，以避免中文行内出现不自然的字距扩张。
    ]
    #v(6pt)
    #text(size: 16.2pt)[
      标题、页码与章节标记均使用酒红色；黑色只用于正文。彩色仅来自中国传媒大学校徽本身，避免额外的装饰色破坏克制的版面。图片与建筑线稿保留灰阶，与纸面自然融合。
    ]
    #v(6pt)
    #text(size: 16.2pt)[
      最后一段用于检验页面底部的留白。若正文超过四段，建议改用双栏版式，或拆分为两页；不要缩小字号来强行容纳内容。
    ]
  ]
]

// 04 — formula page ------------------------------------------
#slide(
  kicker: [FORMULA / 02],
  title: [正文与公式],
  lead: [公式随正文居中排版，编号置于右侧；不使用底色、边框或装饰线。],
)[
  #set par(leading: 0.72em)
  #text(size: 15.5pt)[
    此处为正文占位文本，用于检验公式前后的阅读节奏。先说明问题，再给出公式；不要让公式孤零零地悬在页面上。正文保持左对齐，行距略宽，以便读者在公式前后停留。
  ]
  #v(5pt)
  #text(size: 15.5pt)[
    第二段可以交代公式的来源、假设与适用条件。若推导较长，应拆到下一页或附录；一页只保留一个核心公式，其余内容作为解释与限定。
  ]
  #v(8pt)
  #formula(
    $ cal(F)(omega) = frac(1, sqrt(2 pi)) integral_(-infinity)^infinity f(t) e^(-i omega t) dif t $,
    tag: "1",
  )
  #v(3pt)
  #align(center)[
    #text(size: 9.6pt, fill: gray)[
      其中 $omega$ 为角频率，$f(t)$ 为时域信号，$cal(F)(omega)$ 为其频域表示。
    ]
  ]
  #v(10pt)
  #set text(size: 13.6pt)
  #bullets(
    [要点占位：公式前先说明要解决的问题],
    [要点占位：公式后再解释符号与适用范围],
    [要点占位：同一页只保留一个核心公式],
  )
]

// 05 — Q & A --------------------------------------------------
#end-slide(
  title: [Q & A],
  subtitle: [Thank you for listening!],
  note: [欢迎批评指正 · 中国传媒大学],
)
