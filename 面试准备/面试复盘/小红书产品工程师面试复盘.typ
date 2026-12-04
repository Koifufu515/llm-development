#set document(title: "小红书产品工程师面试复盘")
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
  #text(size: 22pt, weight: "bold", fill: accent)[小红书产品工程师面试复盘]
]

== 1. 请做一下自我介绍。

== 2. 介绍一下你在哈啰的经历。你做了哪些 Agent 相关工作？项目的重难点是什么？

#followups
- 可以介绍一下业务场景。

== 3. 你们的业务 Agent 分了哪些类？

== 4. ★ 为什么要单独做一个路由 Agent？这样设计有什么优缺点？

#followups
- 能不能在同一个业务 Agent 里按需调用子 Agent 或工具？

== 5. ★ 为了保证路由准确性，你们做了哪些工作？

#followups
- 如果用户聊了几轮后出现多个意图，怎么处理？

== 6. Skill 里包含哪些内容？它和 Workflow 有什么关系？

== 7. 你们做了 Agent 的上下文压缩吗？

== 8. ★ 如果 Agent 需要更早的对话，它会主动加载吗？

#followups
- 它怎么判断要不要加载？具体流程是怎样的？

== 9. ★ 你们什么时候做上下文压缩？具体用了什么方法？

#followups
- 还有哪些上下文压缩方法？
- 有主动压缩吗？

== 10. ★ 结合现有方案，怎么做一套功能比较完整的记忆系统？

#followups
- 你说的历史摘要是做上下文压缩，还是写到某个地方？
- 短期记忆和上下文有什么区别？

== 11. 长期记忆什么时候写、写到哪里、怎么召回？

== 12. 用向量检索召回长期记忆有什么缺点？

== 13. ★ 本地文件记忆和远程记忆系统各有什么优缺点？

#followups
- 从性能和准确率上怎么比较？

== 14. ★ Agent Harness 的输入和输出有哪些？消息是怎么流转的？

== 15. 你们做过哪些 Agent 评测？

== 16. ★ 如果从零做一套本地评测系统，怎么用测试集对比不同提示词的效果？

#followups
- 提示词和工具有多个版本时，怎么做回归测试？
- 升级系统提示词后，怎么验证效果有没有变好？

== 17. 知行智能旅行助手的用户使用场景是什么？

== 18. 知行的状态流转是由流程规则判断，还是由模型给出结果？

#followups
- 整个规划流程是固定的吗？

== 19. ★ 知行的状态机流转具体是怎么实现的？状态是怎么管理的？

#followups
- 多个规划步骤的状态怎么抽象？每个节点有哪些状态？
- 怎么判断交通这一步已经结束，可以进入住宿阶段？
- 状态机里的转换规则是什么样的？能举个例子吗？

== 20. ★ LangGraph 的 Checkpoint 机制是怎么实现的？什么时候保存，什么时候恢复？
