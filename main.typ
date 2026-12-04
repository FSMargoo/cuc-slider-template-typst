#import "cuc-slides.typ": *

#show: cuc-slides

#title-slide(
  title: [在此输入标题],
  subtitle: [在此输入副标题],
  author: [汇报人姓名],
  affiliation: [中国传媒大学 · 学院名称],
  date: [2026 年 12 月],
)

#toc-slide(
  entries: (
    [第一章 · 章节标题],
    [第二章 · 章节标题],
    [第三章 · 章节标题],
    [结语 · 讨论],
  ),
  active: 0,
)

#slide(
  kicker: [SECTION 01],
  title: [在此输入页标题],
  lead: [在此输入一句导语。],
)[
  #set par(leading: 0.72em)
  #text(size: 16.2pt)[
    在此输入正文。正文默认左对齐；每段控制在三至四行，段间不额外留白。
  ]
  #v(8pt)
  #formula(
    $ integral_a^b f(x) dif x = F(b) - F(a) $,
    tag: "1",
  )
]

#end-slide()
