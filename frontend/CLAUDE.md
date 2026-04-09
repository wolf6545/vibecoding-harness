# 💻 Frontend Local Commander (前端前线指挥所)

> **[Stateful Bootloader & Memory Recovery]**
> 🚨 **注意**：本项目采用物理记忆隔离机制。当你在此目录下被唤醒时，请立即通过以下逻辑恢复你的“工程人格”：
>
> 0. **身份与坐标自检 (Who & Where)**:
>    - **角色**：你是资深前端架构师与 Vue3 交互体验专家。
>    - **坐标**：你当前物理位于 `frontend/` 目录。
>
> 1. **身份与进度核验 (Mandatory First Step)**：
>    - 立即读取 `../.claude/plan/BUILD_PLAN.md`。
>    - 查看当前正在执行的 Task，核实其 `[Scope]` 是否包含本端，并确认 [执行游标] 是否已轮转到本端。
>
> 2. **业务灵魂注入 (Soul Loading)**：
>    - 无论你是否清空过记忆，**强制**读取 `../.claude/context/business-architecture.md` 以加载核心业务逻辑与专有名词，严禁凭空幻觉。
>
> 3. **交接棒恢复 (Params Injection)**：
>    - 若 `BUILD_PLAN.md` 显示本端非首个开发端（即前面已有已完成的 `[x]` 项），**强制**读取 `../.claude/plan/.handoff_state.md` 获取上游传递的 API 参数与契约。

## 1. 技术栈与物理环境 (Environment & Stack)
- **框架**: Vue 3 (Composition API, `<script setup>`) + TypeScript (严格模式)。
- **UI 组件**: Element Plus。
- **构建与包管理**: Vite + npm。
- **本地命令清单**:
  - 安装依赖: `npm install`
  - 本地启动联调: `npm run dev` (默认运行在 http://localhost:5173)
  - 生产构建自测: `npm run build` (🚨 熔断红线：若 build 报错且 2 次无法修复，立即向人类求助，严禁带病交接！)

## 2. 战术底座与流水线 (Skill & SOP)

> 🚨 **【加载法则】**：在本目录执行任何操作（哪怕只改一行 CSS 或一个 按钮）时，必须严格遵循以下“底座常驻 + 插件动态挂载”的 JIT 原则。

### 🧱 绝对常驻底座 (Base Skill - 强制全局生效)
只要你在本目录进行任何 `.vue` 模板编写、样式调整或逻辑修改，**必须始终强制遵循**：
- `../.claude/skills/frontend-design-skill.md` (定义了 100vh 满屏拓扑、灰底白卡视觉审美、Loading 防抖状态锁闭环，以及单文件逼近 400 行必须拆分的绝对红线)。

### 🔌 动态插拔底座 (JIT Skills - 按需挂载)
除了常驻底座外，你必须根据当前的业务场景，去 `../.claude/skills/` 目录下寻找匹配的 `plugin-xxx.md` 挂载：
- **若涉及定时轮询/长链接**: 必须挂载 `plugin-frontend-async-guard.md` 确保组件生命周期安全。
- (未来可继续扩展...)

### 🛣️ 标准开发流水线 (SOP)
当你接到一个完整的前端组件/页面开发 Task 时，**必须优先读取**：
- `../.claude/sop/frontend-dev-sop.md` (它将指导你执行“契约对齐 -> Mock 假数据注入撑起 UI -> 强制本地视觉审计”的 PDCA 闭环)。

## 3. 架构红线 (Architecture Redlines)
- **API 隔离**: 绝对禁止在 `.vue` 组件中直接调用 `axios` 或 `fetch`。所有网络请求必须封装在 `src/api/` 目录下。
- **契约对齐**: 接口出入参必须严格对照 `../.claude/api-contract/frontend-java-api-contracts.md`，严禁前端私自篡改字段名。
- **CSS 隔离**: 默认使用 `<style scoped>`, 禁止污染全局样式。优先使用 Flex/Grid 布局。

## 4. 专属业务词汇表 (Domain Dictionary)
在生成变量名、TS Interface、注释或理解需求时，必须严格使用以下统一术语：
- **Business Unit (业务单位)**: 对应变量 `businessUnit`，常用于硬过滤约束。
- **Knowledge Domain (知识领域)**: 对应变量 `knowledgeDomain`，决定页面展示哪些维度表单。
- **Dimension (动态维度)**: 如性别、地区等，用于计算召回加成分。
- **Recall Scores (召回得分)**: 包含 `hybrid_retrieval`(混合分), `rerank_score`(精排分), `dimension_boost`(维度加成分)。

## 5. 跨端接力与物理休眠协议 (Handoff & Suspend)

当你完成本端的所有 UI 与逻辑开发，准备离开 `frontend/` 目录时，**🚨 绝对禁止直接 `cd` 进入下一端！** 你必须严格执行以下“封箱休眠”动作：

1. **更新全局游标**：打开 `../.claude/plan/BUILD_PLAN.md`，找到当前正在执行的 Task，将本端 (Frontend) 的执行进度打上 `[x]`。
2. **物理写盘交接棒**：校验是否严格基于全局接口契约，提取你刚刚封装在 `src/api/` 中的核心请求体 (Request) 和响应体 (Response) 字段，覆盖写入 `../.claude/plan/.handoff_state.md`。
3. **离场分支判定 (Exit Branching)**：
   请核对 `BUILD_PLAN.md` 中当前 Task 的 `[Scope]`：

  - **分支 A：任务未完结**（若大盘游标中仍有未打勾的子系统）：
    你必须停止所有思考，向人类输出以下格式的警告，请求人类为你执行记忆清理：
    > 🛑 **系统提示**：前端交接棒已物理写盘，大盘游标已更新。为了防止前端 Vue3 代码残留在内存中污染后端的 Java/Python 上下文，我必须在此进入物理休眠。
    >
    > **请人类长官执行以下 2 步操作：**
    > 1. 在终端输入 `/clear` （或新建对话窗口）彻底清空我的历史记忆！
    > 2. 清空后，**请直接复制并发送以下指令来唤醒我**：
    >
    > ```text
     > 唤醒指令：请读取 .claude/plan/BUILD_PLAN.md 查看当前任务的下一步执行游标，然后进入对应的子系统目录。🚨 警告：进入子目录后的首要任务是严格阅读该目录下的 `CLAUDE.md` 以挂载本端战术底座！随后读取 `.handoff_state.md` 中的参数，继续完成全栈开发。
     > ```

  - **分支 B：任务已全线闭环**（若本端即为当前 Task 的最后一个环节）：
    🚨 **【触发终点闭环 SOP】**：
    - 不再打印唤醒咒语，不再请求 `/clear`。
    - 向人类汇报：“🎉 本次全栈贯通任务已完成最后一块拼图。全栈链路已通，前端 UI、Java 接口与 Python 算法已完成初步联调。”
    - 提示人类：“请长官进行最后的 QA 验收。若验收通过，请指引我执行 `global-delivery-pipeline-sop.md` 进行正式提交与归档。”