#import "cuc-slides.typ": *

#show: cuc-slides

#title-slide(
  title: [在此输入标题],
  subtitle: [在此输入副标题],
  author: [汇报人姓名],
  affiliation: [中国传媒大学 · 学院名称],
  date: [2026 年 12 月],
)

#menu-slide()

#slide(
  title: [在此输入页标题],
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

#slide(
  title: [第二页标题],
)[
  #text(size: 16.2pt)[
    第二页正文占位。目录会自动收集所有带标题的页面，不需要手写条目。
  ]
]

#end-slide()
