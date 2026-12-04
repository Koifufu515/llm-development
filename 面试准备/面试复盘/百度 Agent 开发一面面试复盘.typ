#set document(title: "百度 Agent 开发一面｜面试复盘")
#let accent = rgb("#B45A14")
#let ink = rgb("#20252b")
#set page(paper: "a4", margin: (x: 26mm, top: 21mm, bottom: 21mm), numbering: "1")
#set text(font: ("Times New Roman", "Kaiti SC"), size: 14pt, fill: ink, lang: "zh")
#set par(justify: false, leading: .95em, spacing: 18pt)
#set heading(numbering: none)
#set list(spacing: 5pt)
#show heading.where(level: 1): it => block(width: 100%, sticky: true, above: 16pt, below: 11pt)[
  #text(size: 20pt, weight: "bold", fill: accent, it.body)
  #v(3pt)
  #line(length: 100%, stroke: .65pt + accent)
]
#show heading.where(level: 2): it => block(sticky: true, above: 23pt, below: 12pt,
  text(size: 17pt, weight: "bold", it.body))

#let followups = block(sticky: true, below: 5pt)[*追问*]

#block(sticky: true, below: 8pt)[
  #text(size: 22pt, weight: "bold", fill: accent)[百度 Agent 开发一面｜面试复盘]
]

== 1. 请简单做一下自我介绍。

#followups
- 你是 2028 年毕业吗？
- 你能实习多久？

== 2. ★ 搜索二维矩阵。给定二维矩阵和 `target`，判断 `target` 是否在矩阵中。

#followups
- 如果是一维有序数组，你会怎么查找？
- 你这版逐行二分的时间复杂度是多少？
- 外层遍历能不能也改成二分？能不能把整个矩阵看成一维数组来查找？

== 3. 详细讲一下你在哈啰做的热线客服 Agent 项目。

#followups
- 路由 Agent 和业务 Agent 是什么关系？
- 一个路由 Agent 可以对应多个业务 Agent 吗？

== 4. 路由 Agent 的意图识别准确率是多少？

#followups
- 有没有遇到过识别不准确的情况？怎么提升识别准确率？

== 5. ★ 你们的整体编排和业务 Agent 分别用的是 Workflow 还是 ReAct？

#followups
- ReAct 最基本的执行循环是什么？
- 业务 Agent 为什么要用 ReAct？简单的 Workflow 能不能完成同样的业务？
- 如果在 Workflow 里用 Prompt 判断下一步该调用哪个工具，一条链路走到底，能不能满足需求？什么情况下才需要循环？

== 6. 展开讲一下你们项目里的状态机。

== 7. ★ 你了解 Agent Harness 吗？日常工作中有没有相关实践？

== 8. 这个项目做了几个月？
