#set document(title: "面试复盘题目清单")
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
  text(size: 17pt, weight: "regular", it.body))

#let followups = block(sticky: true, below: 5pt)[*追问*]

#block(sticky: true, below: 8pt)[
  #text(size: 22pt, weight: "bold", fill: accent)[面试复盘题目清单]
]

= 一、自我介绍与岗位匹配

== 1. 请简单做一下#strong[自我介绍]。

#followups
- 你是 2028 年毕业吗？
- 你能实习多久？

== 2. 你主要想做 #strong[Agent 开发]吗？你对#strong[交易管理和交易自动化]这类后端工作感兴趣吗？

#followups
- 你之前了解量化行业吗？
- 我们主要用 Python，你能接受换开发语言吗？

== 3. 你平时学过哪些算法和模型？有自己#strong[构建过数据集、训练过模型]吗？

= 二、哈啰客服 Agent

== 1. 介绍一下你在哈啰的实习。这个项目是什么#strong[业务场景]，解决了什么问题？#strong[你具体做了什么]？

#followups
- 这些业务具体用到了哪些技术？

== 2. 这个项目做了几个月？

== 3. 你们的客服系统是 #strong[Multi-Agent 架构]吗？#strong[底层用的是什么框架]？

== 4. 业务路由 Agent 怎么#strong[把工作交给具体的业务处理 Agent]？

#followups
- 路由 Agent 和业务 Agent 是什么关系？
- 一个路由 Agent 可以对应多个业务 Agent 吗？

== 5. 你了解 #strong[Handoff 机制]吗？

== 6. 你们#strong[有多少个 Agent]？分别#strong[怎么分类]？

#followups
- 从用户进线开始，能不能举个例子，把整个业务处理流程讲一遍？
- 顺风车和小哈换电是两条业务线，可以理解为对应两个业务 Agent 吗？
- 除了订单争议，还有哪些类别的业务 Agent？它们的区别是 Skill 不一样吗？

== 7. 路由 Agent 会#strong[识别哪些意图]？

== 8. 路由 Agent 的意图识别准确率是多少？

#followups
- 有没有遇到过识别不准确的情况？怎么提升识别准确率？

== 9. 你们的整体编排和业务 Agent 分别用的是 Workflow 还是 ReAct？

#followups
- ReAct 最基本的执行循环是什么？
- 业务 Agent 为什么要用 ReAct？简单的 Workflow 能不能完成同样的业务？
- 如果在 Workflow 里用 Prompt 判断下一步该调用哪个工具，一条链路走到底，能不能满足需求？什么情况下才需要循环？

== 10. 你们怎么#strong[管理多轮会话的上下文]？每轮会把哪些历史信息发给模型？

#followups
- 你们用的框架上下文窗口有多大？
- 具体的压缩机制是什么？

== 11. LangGraph 的 #strong[Checkpointer] 是什么？

== 12. 展开讲一下你们项目里的状态机。

== 13. 为什么会出现#strong[跳步]？

== 14. 为什么把状态存到 #strong[Redis]，而不是 MongoDB？

== 15. 为什么用户切换订单后，会出现#strong[处理错订单]的情况？这和#strong[上下文]有什么关系？

#followups
- 切单以后，哪些信息必须重置，哪些可以保留？

== 16. 订单预查过一次后，模型还能调用#strong[同一个查单工具]吗？

== 17. #strong[人工审批]是框架生命周期自带的，还是你们#strong[自己加的拦截点]？

#followups
- 为什么用 Hook？审批通过和拒绝后分别怎么处理？
- 为什么不直接去掉退款工具，遇到退款就让人工处理？

== 18. 如果客服 Agent 在一轮#strong[处理过程中报错]，这一轮怎么收尾？#strong[下一轮从哪里继续]？

== 19. 你们的 Agent 是通过#strong[语音]跟用户交流吗？有没有#strong[降级机制]？

#followups
- 线上遇到模型故障或 429 怎么处理？
- 如果换成一个明显更弱的模型，你会怎么办？

== 20. ASR 转写不准时，后面的 #strong[Agent 怎么处理]？

#followups
- 用户说完一句话后，系统到开始输出文本大概需要多久？
- 模型推理有没有做过预热优化？
- 用的是什么模型，或者模型的参数规模是多少？

== 21. 热线 SSE 流式输出的#strong[首 Token 时间]有统计吗？

== 22. #strong[承接话术]是怎么生成的？

== 23. 用 LLM #strong[识别用户向监管或媒体投诉的倾向]，这部分是你设计的吗？具体怎么做的？

== 24. 有没有把普通用户的诉求#strong[误判成高风险]的情况？#strong[误判有减少吗]？

#followups
- Precision 是什么意思？
- 你们会定期回看 Agent 处理的工单吗？人工会重新审核高风险判断吗？
- 离线评测数据集还会继续补充吗？

== 25. 你们怎么知道#strong[业务办理效果]变好了？最终看#strong[哪些指标]？

#followups
- 日均托管量和未转人工比例分别是什么意思？
- 除了外投率，有没有其他指标衡量业务价值？有没有考虑人工处理成本？
- 线上的误退款率是多少？提到的退款金额来自哪些业务线？

== 26. #strong[MCP 和 CLI] 有什么区别？

= 三、哈啰社媒口碑分析

== 1. 你在哈啰实习期间，有没有#strong[独立负责过一件从头到尾做完的事]？

#followups
- 社媒主帖和评论的数据从哪里取？大模型在筛选环节具体判断什么？
- 筛选用的模型是哈啰自己部署的，还是直接调用官方接口？
- 你在筛选这一步具体做了什么？SQL 是你自己写的，还是用模型辅助生成的？
- 以数据筛选为例，你会怎么写一个 Skill？里面包含哪些东西？

== 2. 社媒口碑#strong[打标和校验]过程中，有没有遇到什么困难？

#followups
- 情感判断标准是谁定的？模型输入是什么？输出是二分类还是多分类？
- 除了情感，还打哪些标签？
- 为什么营销帖和推广帖要到打标阶段才区分？能不能在筛选阶段先处理？

== 3. 打标结果怎么和#strong[客服业务形成闭环]？

#followups
- 这部分是你推进的吗？客服侧拿到结果后怎么用？
- 处理后，下一轮评测还会再检查吗？
- 看板能跟踪单个案例的处理结果，还是只能看整体趋势？

= 四、知行智能旅行助手

== 1. #strong[智能旅行助手]是做什么的？

#followups
- 能举一个你实际用过的例子，讲一下系统内部是怎么处理的吗？

== 2. #strong[为什么要自己做旅行助手]？直接用 ChatGPT、豆包或千问可以吗？

#followups
- 你试过其他 Personal Agent 产品吗？
- 如果把攻略整理成文档交给 ChatGPT，让它按文档规划，你的项目有什么不同？
- 整个项目用到了什么技术？

== 3. #strong[车次、住宿、天气和景点信息]#strong[分别从哪里来]？

== 4. 知识库里的#strong[旅游攻略]是怎么#strong[收集和整理]的？

#followups
- 有没有用到小红书这类内容平台的数据？

== 5. #strong[为什么要在知行里加 RAG]？已经能联网查攻略，为什么还要#strong[保留知识库]？

#followups
- 用户问一个景点时，系统怎么决定查知识库还是实时搜索？查出来的内容怎么用进行程？
- 为什么不直接把资料放在飞书文档里，通过 CLI 或 MCP 获取？

== 6. 知行的#strong[知识检索和检索优化]是怎么实现的？

#followups
- BM25 和向量检索在项目里分别是怎么用的？

== 7. 你做的 #strong[Agent 评测]具体是做什么的？#strong[为什么还需要做评测]？

= 五、后端基础

== 1. Python 的#strong[进程和线程]有什么区别？

== 2. 你了解 #strong[Python 装饰器]吗？

== 3. 数据库#strong[索引为什么能加快查询]？常见的#strong[索引数据结构]有哪些？

#followups
- 为什么 MySQL InnoDB 常用 B+ 树？它在磁盘读写和范围查询上有什么优势？

== 4. 数据库#strong[索引]在哪些情况下会#strong[失效]？

== 5. 你在哪些#strong[实际场景]用过 #strong[Redis]？

#followups
- Redis 有哪些常用命令？
- 你用过 Redis Stream 吗？

== 6. 你用过 #strong[Django、Flask] 这类 Python 后端框架吗？

== 7. 你之前做过#strong[前端开发]吗？

== 8. 客户端怎么#strong[发起一个 SSE 请求]？

== 9. Java 里怎么#strong[自定义一个注解]？

== 10. 团队协作时遇到 #strong[Git 分支冲突]，你一般怎么处理？

== 11. 什么是 #strong[RAG]？它解决什么问题？#strong[从收到问题到生成回答]，一般经过哪些步骤？

= 六、AI 辅助开发

== 1. 你平时用什么 #strong[AI 工具]开发？

#followups
- 如果 Agent 任务要跑一个小时，你又不能一直守在电脑旁，怎么在任务完成后自动收到通知？通知机制的原理是什么？
- 有没有自己做过工具或 Skill，提高 Agent 完成任务的稳定性？

== 2. 你平时怎么处理#strong[长上下文]？

#followups
- 用 Codex 做长项目时，怎么保证上下文压缩后还有足够的信息继续开发？

== 3. AI 写代码比你理解得快，已经合并了很多 AI 写的代码，后续要#strong[维护或加功能]时，你怎么补上#strong[对代码的理解]？

== 4. 如果让你用 AI 开发一个新模块，#strong[从拿到需求到交付]，你会怎么做？怎么#strong[验收生成的代码]？

== 5. 如果 AI #strong[顺手改了其他模块]，你怎么发现和处理？怎么#strong[控制下一轮的修改范围]？

== 6. 你了解 #strong[Agent Harness] 吗？日常工作中有没有相关实践？

= 七、模型评测

== 1. 如果要开发一个工具，#strong[自动评估现成翻译模型的效果]，你会怎么做？

#followups
- 翻译质量用哪些具体指标衡量？
- 如果按句评估，工具怎么判断一句译文翻对了没有？怎么统计翻对了多少句？

= 八、算法手撕

== 1. #strong[验证二叉搜索树]

== 2. #strong[反转链表 II]

== 3. 搜索二维矩阵。给定二维矩阵和 `target`，判断 `target` 是否在矩阵中。

#followups
- 如果是一维有序数组，你会怎么查找？
- 你这版逐行二分的时间复杂度是多少？
- 外层遍历能不能也改成二分？能不能把整个矩阵看成一维数组来查找？
