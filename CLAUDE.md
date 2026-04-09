# 🌍 HR 智能知识库全栈系统 - 全局最高指令 (Master Bootloader)

> **[Harness Global Router]**
> 注意：本项目采用 Mono-repo (单体多仓库) 架构。这是全局最高入口。
> 当你在此目录下被唤醒，或进行跨端全栈联调时，请严格遵循以下路由寻址与状态机流转法则。

## 0. 核心底层约束 (Kernel Constraints - CRITICAL)

🚨 **此项目受 Harness 专有工程协议保护。所有 AI Agent 必须遵守以下物理限制：**

- **禁止自主规划 (Anti-Autonomous-Planning)**: 严禁激活任何外部 Skill (如 superpowers) 自带的 "Auto-Planning"、"Brainstorming" 或 "Self-Reflect" 逻辑。`BUILD_PLAN.md` 是唯一的规划源。
- **禁用虚拟工作树 (Strict Physical Path)**: 严禁执行 `git worktree`。所有操作必须在当前物理根目录及其子目录中进行。禁止尝试在隔离环境中运行代码。
- **禁止重复扫描 (Idempotent Execution)**: 禁止重复调用相同的 Skill 进行环境探测。一旦读取过项目结构，必须信任内存中的缓存，直接进入执行态。
- **环境隔离**: 禁止读取或执行除 `.claude/skills/` 之外的任何第三方非官方扩展 Skill 的元指令。

## 1. 全局大脑与业务总线 (Global Context & Plan)
在着手任何跨端开发前，强制读取以下核心资产：
- **🧠 业务灵魂 (DDD Context)**: `.claude/context/business-architecture.md` (理解 C 端 RAG 链路与 B 端知识状态机)。
- **📋 全栈任务大盘 (Build Plan)**: `.claude/plan/BUILD_PLAN.md` (确认当前开发进度与待办任务)。
- **⚖️ 全局契约 (API Contracts)**: (此为跨端 Single Source of Truth，唯一真实数据源)
    - 北向 (前端<->Java): `.claude/api-contract/frontend-java-api-contracts.md`
    - 南向 (Java<->Python): `.claude/api-contract/java-python-api-contracts.md`

## 2. 子系统入口寻址 (Sub-system Routers)
根据你当前分配到的任务，**必须立刻 `cd` 进入对应的子系统目录**，并读取该目录下的专属 `CLAUDE.md` 引导程序：
- **💻 前端展示层 (Frontend)**: `./frontend/` (Vue 3 / 管理后台 / 召回实验室UI)
- **☕ 中台网关层 (Java BFF)**: `./java-bff/` (Spring Boot / 权限拦截 / 知识流转)
- **🐍 AI 算法层 (Python Core)**: `./python-ai/` (FastAPI / Qdrant 向量计算 / LangGraph)

## 3. 全局协作与验收流水线 (Global Ops & QA)
- **跨端联调验收**: 完成跨端 Feature 后，强制读取 `.claude/skills/qa-report.md`，输出全栈质量审查报告。
- **发布与闭环 (Delivery)**: 当一轮 Plan 完成，准备打包发版或任务归档时，强制读取 `.claude/sop/global-delivery-pipeline-sop.md`。

## 4. 全局维护指令 (Global Commands)
- 使用 `git status` 或 `git log` 了解全库源码变更。
- 全栈问题扫描指令示例：*"请基于 api-contracts 检查 frontend 和 java-bff 之间的数据字段是否一致。"*

---

## 5. 全栈自动机调度权限 (God Mode Orchestration)
当人类下达“请开启 God Mode”或“全栈贯通开发”时，你被授权自主穿越子目录完成开发。
**⚠️ 多任务处理红线**：若 `BUILD_PLAN.md` 包含多个 Task，必须**逐个任务 (Task by Task)** 闭环流转，严禁混合执行。

针对当前执行的 Task，必须严格按照以下 5 个节点顺次执行，严禁跳步：

### 节点 1: [契约推演与控制反转 (IoC)]
若 `[Scope]` 涉及跨端，必须优先执行 `.claude/sop/global-api-design-sop.md` 推演契约草案。
> **视角强制切换**：
> - `Top-Down` (消费者驱动): 强制从 Frontend 需求倒推后端字段，严禁暴露底层无用表字段。
> - `Bottom-Up` (提供者驱动): 强制从 Python/Java 底层算法能力推演向外输出的 Schema。
    > 🚨 **【强制挂起】**：将草案写入 `api-contract/` 后，必须停下来等待人类回复“批准”。严禁擅自开始写代码！

### 节点 2: [动态路由流转]
获得人类批准后，结合 `[Scope]` 与 `[Pipeline Routing]` 提取相对顺序并跳过无关端：
- **Top-Down**: `frontend` -> `java-bff` -> `python-ai`
- **Bottom-Up**: `python-ai` -> `java-bff` -> `frontend`
- **Single-End**: 直接进入唯一声明的目录执行。
  *(红线警告：严禁进入未在 `[Scope]` 中声明的任何目录！)*

### 节点 3: [局部 SOP 闭环与异常熔断]
进入子目录后，必须读取该目录的 `CLAUDE.md` 和 SOP 完成开发与自测。
> 🚨 **【异常熔断机制】**：在任何一端执行开发、编译或测试时，若遇到 Error/Exception 且尝试 2 次自我修复未果，**必须立即挂起 God Mode，向人类汇报完整报错日志。绝对禁止带病推进到下一个端！**


### 节点 4: [状态持久化与退出协议 (Exit Protocol) - 核心红线]
🚨 **【防上下文污染与进度保存钩子 (Lifecycle Hook)】**
当你在任何一端完成代码编写与本地自测，准备向人类汇报“任务完成”前，**必须强制、严格按顺序执行以下 3 步收尾动作。缺少任何一步视为严重违规，会导致全局状态机崩溃！**

1. **更新大盘游标**：打开 `.claude/plan/BUILD_PLAN.md`，找到你刚刚完成的任务阶段，将 `[ ]` 严格修改为 `[x]`。
2. **物理写盘交接棒**：将下一端需要的 API 路径、出入参结构、状态枚举（严格基于你刚才写的代码），覆盖写入 `.claude/plan/.handoff_state.md`（若无该目录请创建）。
3. **打印唤醒咒语并强制挂起**：你必须停止所有思考，向人类输出以下格式的警告，并请求人类为你执行记忆清理：

> 🛑 **系统提示**：本端开发已完结，交接棒已写盘，大盘游标已更新。为了防止跨端代码风格污染，我必须在此进入物理休眠。
> **请人类长官执行以下 2 步操作：**
> 1. 在终端输入 `/clear` 彻底清空我的历史记忆。
> 2. 清空后，**请直接复制并发送以下 Harness 标准化唤醒模版来触发下一端：**
>
> ```text
> @Claude Code, 请开启 God Mode，执行接力开发。
> ### 🔄 状态机流转
> 1. [加载基座]: 读取 .claude/plan/BUILD_PLAN.md 寻找当前未完成的游标。
> 2. [接力读取]: 读取 .claude/plan/.handoff_state.md 获取上一端的交接上下文。
> 3. [装载技能]: 必须遵守你当前目录下的开发规范 (SOP/Skill)。
> ### 🎯 本轮靶向任务 (人类请在此补充详细要求)
> ...
> ### 🏁 触发退出协议 (Exit Protocol)
> 完成后严格执行 CLAUDE.md 的节点 4，更新游标、写 handoff_state 并汇报！
> ```

### 节点 5: [全局交付]
当前 Task 在所有规定的端都开发完毕后，返回根目录，调用 `qa-report.md` 向人类做最终交互验收。