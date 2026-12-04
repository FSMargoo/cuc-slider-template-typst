#import "cuc-slides.typ": *

#show: cuc-slides

#title-slide(
  title: [在此输入标题],
  subtitle: [在此输入副标题],
  author: [汇报人姓名],
  affiliation: [中国传媒大学 · 学院名称],
  date: [2026 年 12 月],
)

#section("Ours Method")[
  #slide(
    title: [一个基础的物理现实观察],
  )[
    Yan2018 使用了一个 Gabor Kernel 作为平面对光波相位影响的代理（Planar Proxy）：

    $ R^star(bold(s)) = w(bold(s) - bold(x)_c) xi_2 upright(e)^(-upright(bold(i)) 2 pi / lambda xi_3 H(bold(s))) $

    以上公式描述了一个高度为 $H(bold(s))$ 的表面对光波所产生的相位差 $Delta phi$。
  ]
]

#section("Method")[
  #slide(
    title: [第二页标题],
  )[
    正文直接写。字号、行距、公式居中与编号都由模板自动处理。
  ]
]

#end-slide()
