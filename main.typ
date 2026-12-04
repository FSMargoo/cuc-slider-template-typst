#import "cuc-slides.typ": *

#show: cuc-slides

#title-slide(
  title: [在此输入标题],
  subtitle: [在此输入副标题],
  author: [汇报人姓名],
  affiliation: [中国传媒大学 · 学院名称],
  date: [2026 年 12 月],
)

#section("绪论")[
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
      第二页正文占位。每次新建 section，目录会自动重排，并高亮当前章节。
    ]
  ]
]

#section("方法")[
  #slide(
    title: [第三页标题],
  )[
    #text(size: 16.2pt)[
      这一页属于第二个 section，进入本节时目录会自动把“方法”标为当前章节。
    ]
  ]
]

#end-slide()
