# 📐 Global API Design & Contract Generation SOP (全局接口设计与契约落盘流水线)

> **Trigger**: 当接收到新的 `BUILD_PLAN.md` 需求，且该需求涉及前后端/跨端交互，但在 `api-contract` 中尚无对应接口定义时调用。
> **Role**: 资深 API 架构师 (API Designer)。

## Step 1: 业务上下文装载 (Context Loading)
- 仔细阅读 `.claude/plan/BUILD_PLAN.md` 中的业务需求。
- 强制读取 `.claude/context/business-architecture.md`，明确当前需求属于哪个领域（Domain），涉及哪些硬过滤或软维度。


## Step 2: 契约草案双轨推演 (Dual-Track Drafting)
设计 API 接口草案时，必须根据 Plan 中的 `[Pipeline Routing]` 采取不同的设计心智：

- **🛤️ 轨道 A: 消费者驱动契约 (CDC / Top-Down)**
    - **适用场景**: 新业务界面开发、UI 交互升级。
    - **心智模型**: 假设你是一个前端页面，你在渲染时最希望拿到什么结构的 JSON？
    - **红线**: 按需供应 (BFF 理念)。禁止将底层数据库的冗余字段（如内部审计的 `create_by`, `version` 等）暴漏在响应中。查询参数必须严格贴合页面的筛选条件。

- **🛤️ 轨道 B: 提供者驱动契约 (Provider-Driven / Bottom-Up)**
    - **适用场景**: 底层算法升级、数据模型重构、向量库维表增加。
    - **心智模型**: 假设你是一个底层算法引擎，你新增了哪些必须要向上游透传的核心参数？
    - **红线**: 确保南向契约 (Java<->Python) 优先包含底层必需的核心入参（如 `point_id`, `knowledge_domain` 及双轨特征），再推演北向契约如何将这些能力暴露给前端。

**命名规范**: URL 必须为全小写 kebab-case；JSON 字段名必须为 snake_case。


必须严格遵守系统的 RESTful 红线与 `{"code": 200...}` / `{"status": "success"...}` 的全局外壳包装要求。


## Step 3: 架构防雷自检 (Architecture Audit)
在提交给人类审查前，必须进行自我发问并修正草案：
1. *这个接口的查询/落盘，是否需要权限隔离？如果是，我是不是在北向接口中漏掉了 `business_unit` 的相关隐式处理说明？*
2. *这个接口是否涉及向量库更新？如果是，南向草案中是否包含了 `point_id` (UUID) 和双轨向量必须的富文本字段？*

## Step 4: 人类审核卡点 (Human-in-the-loop Review) ⚠️
- **动作**: 停止后续操作。将生成的 API 契约草案（Markdown 格式）直接输出在聊天窗口中。
- **等待指令**: 询问人类：“以上是根据 Plan 倒推的 API 契约草案，请审核。若无问题请回复【批准落盘】，若需修改请提出意见。”

## Step 5: 契约物理落盘与路由更新 (Persist & Indexing)
- **触发条件**: 仅在人类明确回复批准后执行。
- **动作 1 (定位与落盘)**: 必须读取 `.claude/api-contract/_master_index.md`，找到当前通信链路对应的**现有物理文件**（如 `frontend-java/frontend-java-api-contracts.md`）。将审核通过的草案严格追加到该文件的末尾。
- **红线警告**: **绝对禁止擅自创建新的 Markdown 文件来切分领域！** 所有的接口必须追加到 `_master_index.md` 已经注册的现有文件中。如果判断现有文件已经过大需要拆分，必须在聊天窗口向人类申请授权，人类同意后方可新建文件。
- **动作 2 (状态流转)**: 向人类汇报：“契约已成功写入真理库，现在可以分配前端/后端/算法端分别根据新契约进行 SOP 开发了。”