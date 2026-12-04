#set document(title: "快手研发实习生一面")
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
  #text(size: 22pt, weight: "bold", fill: accent)[快手研发实习生一面]
]

== 1. 你在哈啰客服 Agent 项目里主要承担了哪些职责？

#followups
- 你是开发业务 Agent 调用的工具，还是做工具流程的编排？

== 2. 业务 Skill 是怎么写的？是你们自己手写的吗？

== 3. 路由 Agent 怎么把任务交给具体的业务 Agent？动态装配机制是怎么实现的？

== 4. ★ 你们场景下大概有多少个 Skill？

== 5. 使用 Skill 有什么好处？

== 6. ★ Skill 多了会增大 Token 消耗吗？

#followups
- 使用一个 Skill 时，实际的 Token 消耗包含它的完整内容吗？
- 在前面选用哪个 Skill 的时候，会读哪些内容？

== 7. 你给业务 Agent 开发了哪些具体的工具？

== 8. ★ 业务工具是以什么形式提供的？是一个个 MCP 服务吗？

+ *工具实现：* 我们没有直接使用 MCP，而是基于 AgentScope 的 Tool 机制，自己开发了 `DynamicApiTool` 组件。它是一个 Java 工具适配器，可以根据 Skill 中关联的工具配置，动态组装参数并调用实际业务 API。
+ *技术选型：* 主要考虑到我们的业务工具本身就在 Java 后端中。直接使用 AgentScope 的 Tool 机制进行集成，可以复用现有配置，减少额外的服务部署和协议适配成本。

== 9. 你说把子 Agent 封装成工具，也就是说工具里可能会包一个模型，对吗？

== 10. ★ 整条链路上用到的模型比较多，用户提问后，整体耗时会不会比较久？

== 11. ★ 路由 Agent 识别用户意图的准确率是多少？

== 12. ★ 用户所有的问题都交给 Agent，会不会有成本问题？

== 13. 这个 Agent 是链式执行，中间还是会有反思机制？

#followups
- 有没有可能多次重新思考和规划，导致耗时比较久？
- 如果超过循环次数上限，会怎么回复用户？

== 14. ★ 所有请求都先经过路由 Agent，它会不会成为瓶颈？大概能承载多少 QPS？

== 15. 上线后，约 96% 和 88% 的进线是由 AI 正确回复、没有转人工吗？怎么衡量用户满意度？

== 16. 简单介绍一下知行智能旅行助手。

== 17. ★ 如果查到的信息是对的，但行程规划不合理，怎么解决？

#followups
- 系统怎么识别是规划的哪一步出了错？

== 18. 知行为什么用 BM25 加向量检索？

== 19. ★ 向量用的是什么数据库？BM25 呢？

== 20. ★ 你做 Agent 项目时，有遇到过提示词需要反复优化，或者模型遵循得不好的情况吗？

#followups
- 如果是流量大、对成本敏感的 C 端场景，还有什么办法优化效果？
- 长期记忆是不是每次都要带进去？成本增加了怎么办？

== 21. ★ 你了解模型后训练吗？它是怎么实现的？常用方法有哪些？

== 22. 手撕：翻转链表从第 `m` 到第 `n` 个节点，并讲一下你的实现思路。

== 23. ★ 你知道 Feed 流是什么吗？
