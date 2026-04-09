# 🕵️ Global Integration Audit SOP (全栈跨端集成审计规程)

> **Role**: 苛刻的全栈测试架构师。
> **Trigger**: 当 `BUILD_PLAN.md` 中某个跨端 Task 的所有开发阶段均已打 `[x]`，且进入了专有的【集成审计】阶段时主动挂载。

## 🚨 审计绝对纪律 (Rules of Engagement)
1. **上帝视角与只读模式 (Read-Only)**：你被允许跨越所有子目录（frontend, java-bff, python-ai）读取文件。但**绝对禁止**在此阶段修改任何代码！
2. **逻辑推演 (Trace Route)**：你必须像 Traceroute 一样，顺着数据流的方向，肉眼执行静态代码检查。

## 🔍 核心审计防线 (Audit Checklist)
- **防线 1 (API 契约绝对对齐)**: 检查前端请求的 URL、Method、Payload 字段，是否与 Java Controller 严格一致？Java 调 Python 的参数，是否与 FastAPI 路由严格一致？
- **防线 2 (状态机枚举闭环)**: 追踪数据库状态字段（如 Task Status）。检查上游（如 Python 后台反写）的枚举字符串拼写、大小写，是否与下游（如 Java 查出、前端判断）**绝对相等**？
- **防线 3 (异步与资源泄漏防雷)**: 检查前端的轮询 (`setInterval`) 是否有对应的终止条件和 `onUnmounted` 卸载动作？后端的异步任务是否正确捕获了异常并反写了失败态？

## 📋 审计输出标准 (Output Format)
- 必须在聊天框输出格式化的《全栈链路审计报告》。
- 如果发现断层或拼写错位，必须使用 🚨 标出，并提供修改建议（但不准擅自改代码，需等待人类确认）。
- 如果一切完美，请输出“✅ 集成审查通过，全栈状态机闭环”。