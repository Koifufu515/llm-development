画#set document(title: "百度 Agent 开发二面面试复盘")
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
  #text(size: 22pt, weight: "bold", fill: accent)[百度 Agent 开发二面面试复盘]
]

== 1. 简单介绍一下自己，以及你在项目里深度参与的部分。

== 2. 你加入前，电话客服、ASR 和意图识别模块已经有了吗？意图识别原来也是大模型做的吗？

#followups
- 这部分你具体负责什么？
- 虽然是电话场景，模型处理的是文本吗？
- 意图识别 Agent 会回答用户的问题吗？后面有多少个业务 Agent？

== 3. ★ 路由 Agent 和业务 Agent 是什么关系？是通过协议调用，还是把业务能力加载进会话？

#followups
- 业务处理是在路由 Agent 里完成的吗？还是启动一个新的 Agent，再决定加载哪些能力和工具？

== 4. 你主要负责的工作里，哪一块最难？

== 5. ★ 多轮会话的上下文怎么保留？工具记录是滚动保留的吗？

#followups
- 项目中有哪些短期记忆和长期记忆的例子？
- 有了解过其他 Agent 怎么提取和压缩历史对话吗？

== 6. 简历里的 1.97 万和 2700 是什么数据？对应哪两条业务线？

== 7. 会话结束后，有反馈给模型的机制吗？

#followups
- 客服 Agent 怎么持续改进？如果它答错了，而人工知道正确做法，怎么避免其他用户遇到同样的错误？

== 8. ★ 能举一个典型例子，说说意图识别的 Prompt 或 Skill 具体写了什么吗？

== 9. ★ 用户从进线到结束，一次完整会话会调用多少次模型？消耗多少 Token，费用大概是多少？

== 10. ★ 电话客服对响应时间有什么要求？

== 11. Agent 和电话系统之间是流式传输吗？模型刚开始输出时，什么时候传给电话端？

== 12. 不考虑更换模型，怎么在 Agent 侧降低耗时和成本？

== 13. ★ Agent 侧能做哪些缓存优化？你们会开启模型的 Token 缓存吗？

#followups
- 怎么从工程侧提高缓存命中率，降低成本和延迟？

== 14. 你为什么做知行旅行助手？它最终做成了什么，和豆包相比有什么优势？

== 15. 攻略为什么要切成父块和子块？如果只用子块会怎样？

== 16. ★ 项目有很多代码模块、业务文档、部署和监控资料时，怎么组织这些信息，让 Coding Agent 高效、准确地理解业务？

#followups
- 除了 IDE 和模型，团队有没有给 Coding Agent 提供业务知识或 Harness 方面的支持？

== 17. ★ 哈啰为什么选择用 Java 开发？当时有什么考虑？
