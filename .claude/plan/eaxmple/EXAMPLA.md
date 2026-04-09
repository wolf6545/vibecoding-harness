# 🚀 Global Build Plan (Agentic State Machine)

## 🧰 Pre-requisite
- [x] 明确本轮任务范围（Frontend / Java BFF / Python AI）。
- [x] 确认相关 API Contract 已核对完成，并放置在 `.claude/api-contract/` 目录下。
- [x] 确认目标环境与交付物要求（本地联调 / Dev环境）。

---

## 🧱 Task 1: HR 知识库智能问答 (核心 RAG 链路)
- **[Scope]**: `Python-AI`, `Java-BFF`, `Frontend`
- **[Pipeline Routing]**: `Top-Down` (自顶向下：算法 -> 网关 -> UI)

### 🎯 执行游标 (Execution Cursor)
> 🚨 **AI 唤醒后首要看这里**：找到第一个未打 `[x]` 的阶段，进入对应目录执行开发。

- [x] **阶段 0: 全局 API 契约推演 (已完成)**
    - *说明*: 前后台数据交互格式已定义在 `api-contract/hr-qa-contract.md` 中。
- [ ] **阶段 1: Python-AI (当前执行点 👈)**
    - *说明*: 接收 Java 传来的 Query，调用底层 Qdrant 进行混合检索，并组装大模型 Prompt。
    - *交付*: 对外暴露 xxxx 接口。
- [ ] **阶段 2: Java-BFF**
    - *说明*: xxxxx。
    - *交付*: xxxx。
- [ ] **阶段 3: Frontend**
    - *说明*: xxxx。

### 📝 详细需求与约束 (Requirements)
*此部分供各端唤醒后，结合自身战术底座进行详细业务理解：*

1. **Python 端算法约束**：
2. **Java 端安全约束**：
3. **前端体验约束**：


---

## ✅ 验收标准 (Global QA)
- [ ] Python 端 xxxx
- [ ] Java 端 xxxx
- [ ] 前后端物理联调完成，Network 无外部资源请求。