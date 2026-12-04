#set document(title: "网易雷火平台研发面试复盘")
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
  #text(size: 22pt, weight: "bold", fill: accent)[网易雷火平台研发面试复盘]
]

== 1. 请简要介绍一下你的过往经历。

== 2. 你在哈啰实习时参与的工作，具体链路是什么？

#followups
- 每个业务的 Skill 是不是用固定模板填具体业务逻辑？
- 业务逻辑由你直接和需求方对接，还是由对方整理后交给你？

== 3. ★ 你是怎么评估 Skill 效果的？

#followups
- 正式上线前，意图识别的回测数据和指标是怎么设定的？
- 工具调用和工具预调用的准确率是怎么判定的？

== 4. ★ 有限状态机是什么？大致怎么设计？

== 5. ★ Redis 有什么特点？为什么这么快？

== 6. ★ 你们为什么用专用线程池做隔离？具体策略是什么？

#followups
- 线程池是中台提供的，还是你们自己搭建的？用 Java 怎么搭？

== 7. ★ 进程、线程和协程有什么区别？

== 8. 知行旅行助手这个项目是怎么来的？

== 9. 你怎么理解 Agent 的 ReAct 模式？

== 10. ★ 知行为什么采用单 Agent 架构？怎么处理多个用户的请求？

== 11. ★ 知行的景点召回策略和评测数据是怎么设计的？召回不稳具体体现在哪里？

#followups
- 怎么判定召回结果是否正确？用什么数据集和指标？

== 12. ★ 什么是数据库事务？事务在你的项目中用在哪里？

#followups
- 如果状态推进到一半中断，或者只有部分操作成功，事务怎么保障？

== 13. ★ Docker 怎么做进程隔离？

== 14. 手撕算法：全排列（据现场解法判断）。

== 15. 你怎么理解 MCP？

== 16. ★ 什么是 Function Calling？它和 Tool Use 有什么区别？

== 17. ★ 知行为什么选择 PostgreSQL？当时和 MySQL 做过哪些选型对比？

#followups
- 怎么理解关系型和非关系型数据库？可以拿 PostgreSQL 和 MongoDB 对比吗？
