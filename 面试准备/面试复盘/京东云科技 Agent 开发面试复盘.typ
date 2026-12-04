#set document(title: "京东云科技 Agent 开发面试复盘")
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
  #text(size: 22pt, weight: "bold", fill: accent)[京东云科技 Agent 开发面试复盘]
]

== 1. 请做一下简单的自我介绍。

== 2. 你在哈啰的 Agent 项目里主要做了什么？

#followups
- 你独立完成的其他工作主要做什么？也和 Agent 有关吗？
- 社媒口碑分析工作流是基于什么搭建的？

== 3. 哈啰客服 Agent 是用 Java 实现的吗？有没有用框架？

== 4. ★ 你们用 Redis 保存会话状态和订单上下文，这部分的数据量大吗？

== 5. ★ 你们的流式输出考虑过高可用吗？如果输出到一半中断了，怎么处理？

#followups
- 除了播放兜底话术，还有什么处理方式？
- 如果是正在输出数据的服务实例挂了，怎么处理？

== 6. 你了解 Java 的 HashMap 吗？

== 7. ★ JVM 的内存分为哪些区域？各区域分别存放什么？

== 8. 你用过哪些常见的数据库？

== 9. ★ PostgreSQL 的索引是什么结构？

#followups
- 它和 MySQL 的索引有什么区别？

== 10. ★ MongoDB 用的是什么存储结构？

== 11. ★ 怎么理解 Redis 的单线程模型？

== 12. 手撕算法：反转单链表。
