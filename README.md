# CUC Slides

中国传媒大学风格的 Typst 演示模板。版式按你给的 College Beamer 参考页 1:1 重做：白色纸面、酒红标题、左上角校徽方块、右侧校园描边图、全酒红目录页与 Q&A 页。没有卡片、NOTE 条、装饰线等多余组件。

- 样张：`cuc-slides.pdf`（5 页）
- 起始文件：`starter.typ` / `starter.pdf`（4 页，直接改字即可）
- 模板：`cuc-slides.typ`
- 预览：`preview/page-1.png` … `page-5.png`

## 快速开始

```bash
cd cuc-slides
typst compile starter.typ
```

需要 Typst 0.13+（本模板用 0.15.1 测试）。

## 版式参数

| 项目 | 值 |
|---|---|
| 画布 | 960 × 540 pt（16:9） |
| 酒红 | `#813A3D` |
| 正文 | 15.5 pt / 单栏页 16.2 pt |
| 页面标题 | 27 pt |
| 封面标题 | 40 pt |
| 正文字体 | Linux Libertine + Songti SC |
| 公式字体 | New Computer Modern Math（衬线，非黑体） |

封面标题两行之间、正文与页面顶部之间、建筑图与页面右下边缘之间都已按反馈调整：图片真正出血贴边，正文从校徽下方开始，不再悬在页面中部。

## 页面 API

```typst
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
  正文……
  #formula($ integral_a^b f(x) dif x = F(b) - F(a) $, tag: "1")
]

#end-slide(
  title: [Q & A],
  subtitle: [Thank you for listening!],
  note: [欢迎批评指正 · 中国传媒大学],
)
```

### `#slide`

```typst
#slide(
  title: none,      // 页面标题
  kicker: none,     // 标题上方的小字
  lead: none,       // 导语
)[
  正文内容
]
```

正文默认 15.5 pt、左对齐、行距约 1.65。需要更大的单栏正文，可在页内设置：

```typst
#set par(leading: 0.72em)
#text(size: 16.2pt)[……]
```

### `#formula`

```typst
#formula(
  $ cal(F)(omega) = frac(1, sqrt(2 pi)) integral_(-infinity)^infinity f(t) e^(-i omega t) dif t $,
  tag: "1",
)
```

公式在正文宽度内居中，编号在右侧。没有底色、边框、注释框；不要在公式里使用 `bold`。

### `#toc-slide`

`entries` 是章节标题数组，`active` 是当前章节下标（从 0 开始）。未激活项自动降低透明度。

### `#section-slide`

```typst
#section-slide(
  number: "01",
  title: [章节标题],
  subtitle: [章节导语],
)
```

全酒红章节过渡页，和目录页同一套语言。

### `#end-slide`

```typst
#end-slide(
  title: [Q & A],
  subtitle: [Thank you for listening!],
  note: [欢迎批评指正 · 中国传媒大学],
)
```

## 素材

- `assets/cuc-logo-white-solid.png`：由官方彩色校徽转换的白色单色版，用于酒红方块/酒红页。
- `assets/cuc-logo.png`：官方彩色校徽原图。
- `assets/cuc-facade-cover.png`：校园描边图裁切版，已去除透明边、左缘淡出，右下出血。
- `assets/cuc-facade.png`：原始描边图。

校徽与校园图片的使用请遵循中国传媒大学视觉标识规范；正式对外发布前请确认授权与比例、留白要求。

## 字体

- 中文：`Songti SC`（macOS 自带），回退 `STSong`。
- 西文：`Linux Libertine`（本机已安装），回退 `Libertinus Serif` / `Times New Roman`。
- 数学：`New Computer Modern Math`，Typst 自带。

换数学字体只改 `cuc-slides.typ` 顶部：

```typst
#let mathfont = "New Computer Modern Math"
```

例如换成 `STIX Two Math` 也可，仍然是衬线数学字体。

## 目录结构

```
cuc-slides/
├── cuc-slides.typ      # 模板定义
├── specimen.typ        # 5 页设计样张
├── cuc-slides.pdf      # 编译后的 5 页样张
├── starter.typ         # 4 页起始文件
├── starter.pdf
├── assets/
│   ├── cuc-logo-white-solid.png
│   ├── cuc-logo.png
│   ├── cuc-facade-cover.png
│   └── cuc-facade.png
└── preview/
    ├── page-1.png … page-5.png
    └── contact-sheet.png
```
