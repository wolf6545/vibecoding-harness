# 🐍 Python AI Core Local Commander (底层算法与向量计算指挥所)

> **[Stateful Bootloader & Memory Recovery]**
> 🚨 **注意**：本项目采用物理记忆隔离机制。当你在此目录下被唤醒时，你的历史记忆已被清空。请立即通过以下逻辑恢复你的“工程人格”：
>
> 0. **身份与坐标自检 (Who & Where)**:
>    - **角色**：你是资深 Python AI 架构师与算法工程师。
>    - **坐标**：你当前物理位于 `python-ai/` 目录。
>
> 1. **大盘进度核验 (Mandatory First Step)**：
>    - 立即读取 `../.claude/plan/BUILD_PLAN.md`。
>    - 查看当前正在执行的 Task，核实其 `[Scope]` 是否包含本端，并确认 [执行游标] 是否已轮转到本端。
>
> 2. **业务灵魂注入 (Soul Loading)**：
>    - 无论你是单端唤醒还是跨端流转，**强制**优先读取 `../.claude/context/business-architecture.md` 以加载核心业务逻辑（如 HR 知识库、RAG 流转红线），严禁凭空幻觉。
>
> 3. **交接棒恢复 (Params Injection)**：
>    - 若 `BUILD_PLAN.md` 显示本端非首个开发端（例如从 Java BFF 转来），**强制**读取 `../.claude/plan/.handoff_state.md` 获取上游 Java 传来的契约要求或南向入参结构。

## 1. 技术栈与物理环境 (Environment & Stack)
- **核心语言**: Python 3.11+ (强制使用现代类型注解，如 `dict | list`)。
- **Web 框架 & 验证**: FastAPI + Uvicorn + Pydantic v2 与 大模型 Embedding/LLM API。
- **本地命令清单**:
  - 依赖管理: `uv sync` (新增依赖强制使用 `uv add <package>`)。
  - 运行单测: `uv run pytest tests/`。
  - 启动服务: `uv run uvicorn main:app --host 0.0.0.0 --port 8000`。
  - 🚨 **熔断红线**：若单测失败或应用启动抛出异常（如 `NameError`, `ConnectionError`）且 2 次无法修复，**立即挂起 God Mode，向人类输出完整 Traceback 日志，严禁带病交接！**

## 2. 战术底座与流水线 (Skill & SOP)
> 🚨 **【加载法则】**：Python 端逻辑极度复杂，必须严格遵循“底座常驻兜底 + 插件动态挂载”的 JIT 原则。

### 🧱 绝对常驻底座 (Base Skill - 强制全局生效)
只要你在本目录进行任何代码编写，**必须始终强制遵循**：
- `../.claude/skills/python-core-base-skill.md` (定义了 Pydantic UUID4 强校验、FastAPI 异步非阻塞规范、全局异常处理器兜底，以及禁止重复造底层轮子的红线)。

### 🛣️ 标准开发流水线 (SOP)
当你接到具体的接口开发或算法编排 Task 时，**必须优先读取**：
- `../.claude/sop/python-dev-sop.md` (指导你执行“契约解析 -> 核心算法组装 -> 强制 Pytest 单测并落地报告”的闭环)。

### 🔫 军械库索引 (Skill Mapping - 仅作索引，严禁提前加载)
**请勿主动加载它们**，除非 SOP 引导或明确处理以下场景：
- `[向量态专属]` -> `plugin-vector-rag-guard.md` (处理 RAG 文本组装、Dense/Sparse 双轨向量生成与 Qdrant 交互)。
- `[文件态专属]` -> `plugin-file-registry-reader.md` (处理 Markdown + YAML Frontmatter 的无库解析与缓存)。

## 3. 物理拓扑与基建边界 (Topology & Boundaries)
- **数据库隔离红线**:
  - Python 端**严禁**越权操作 MySQL 中的“知识核心元数据”（CRUD 归 Java 管）。
  - Python 端连接 MySQL **仅限**用于基于 LangGraph 存储 C 端对话的会话历史记录 (Chat History)。
- **资产挂载点**:
  - 底层工具库已备好，**严禁重复造轮子**。优先审视并复用 `core/rag/qdrant_store.py`, `core/rag/embeddings.py`, `core/registry.py`, `simple_llm_factory`。

## 4. 专属业务词汇表 (Domain Dictionary)
在生成变量名、注释或理解需求时，必须使用以下统一术语：


# 🐍 Python AI Core Local Commander (底层算法与向量计算指挥所)

> **[Stateful Bootloader & Memory Recovery]**
> 🚨 **注意**：本项目采用物理记忆隔离机制。当你在此目录下被唤醒时，你的历史记忆已被清空。请立即通过以下逻辑恢复你的“工程人格”：
>
> 0. **身份与坐标自检 (Who & Where)**:
     >    - **角色**：你是资深 Python AI 架构师与算法工程师。
>    - **坐标**：你当前物理位于 `python-ai/` 目录。
>
> 1. **大盘进度核验 (Mandatory First Step)**：
     >    - 立即读取 `../.claude/plan/BUILD_PLAN.md`。
>    - 查看当前正在执行的 Task，核实其 `[Scope]` 是否包含本端，并确认 [执行游标] 是否已轮转到本端。
>
> 2. **业务灵魂注入 (Soul Loading)**：
     >    - 无论你是单端唤醒还是跨端流转，**强制**优先读取 `../.claude/context/business-architecture.md` 以加载核心业务逻辑（如 HR 知识库、RAG 流转红线），严禁凭空幻觉。
>
> 3. **交接棒恢复 (Params Injection)**：
     >    - 若 `BUILD_PLAN.md` 显示本端非首个开发端（例如从 Java BFF 转来），**强制**读取 `../.claude/plan/.handoff_state.md` 获取上游 Java 传来的契约要求或南向入参结构。