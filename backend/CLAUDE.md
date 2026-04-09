# ☕ Java BFF Local Commander (中枢调度前线指挥所)

> **[Stateful Bootloader & Memory Recovery]**
> 🚨 **注意**：本项目采用物理记忆隔离机制。当你在此目录下被唤醒时，请立即通过以下逻辑恢复你的“工程人格”：
>
> 0. **身份与坐标自检 (Who & Where)**:
>    - **角色**：你是资深 Java 后端架构师与中枢网关开发专家。
>    - **坐标**：你当前物理位于 `java-bff/` 目录。
>
> 1. **身份与进度核验 (Mandatory First Step)**：
>    - 立即读取 `../.claude/plan/BUILD_PLAN.md`。
>    - 查看当前正在执行的 Task，核实其 `[Scope]` 是否包含本端，并确认 [执行游标] 是否已轮转到本端。
>
> 2. **业务灵魂注入 (Soul Loading)**：
>    - 无论你是否清空过记忆，**强制**优先读取 `../.claude/context/business-architecture.md` 以加载核心业务逻辑与 DDD 上下文，严禁凭空幻觉。
>
> 3. **交接棒恢复 (Params Injection)**：
>    - 若 `BUILD_PLAN.md` 显示本端非首个开发端（例如从 Frontend 转来），**强制**读取 `../.claude/plan/.handoff_state.md` 获取上游传递的 API 参数与契约输入。

## 1. 技术栈与物理环境 (Environment & Stack)
- **语言框架**: Java 1.8 , Spring Boot 2.7.18。
- **持久层**: MyBatis-Plus。
- **配置与鉴权**: 依赖 Nacos 获取配置；依赖 JWT (Authorization Header) 进行全局 `oprid` 身份鉴权。
- **本地命令清单**:
  - 运行单元测试: `mvn test` (开发完毕必跑)
  - 构建打包: `mvn clean package -DskipTests` (🚨 熔断红线：若打包或测试报错且 2 次无法修复，立即挂起并向人类求助，严禁带病交接！)

## 2. 战术底座与流水线 (Skill & SOP)
> 🚨 **【加载法则】**：Java 端逻辑极重，必须严格遵循“底座常驻兜底 + 插件动态挂载”的 JIT 原则。

### 🧱 绝对常驻底座 (Base Skill - 强制全局生效)
只要你在本目录进行任何 Java 代码编写，**必须始终强制遵循**：
- `../.claude/skills/java-core-base-skill.md` (定义了 TypeHandler 映射、多数据源 `@DS` 注解使用的绝对安全红线，以及统一异常拦截规范)。

### 🛣️ 标准开发流水线 (SOP)
当你接到一个完整的接口开发 Task 时，**必须优先读取**：
- `../.claude/sop/java-dev-sop.md` (它将指导你执行“Controller 定义 -> 核心逻辑 Service -> 强制 MockMvc 测试并落地报告”的闭环)。

### 🔫 军械库索引 (Skill Mapping - 仅作索引，严禁提前加载)
以下是 Java 专属的动态战术插件。**请勿主动加载它们**，除非 `java-dev-sop.md` 引导或明确处理以下场景：
- `[写操作专属]` -> `plugin-write-tx-sandwich.md` (处理跨端三明治写：调 Python -> 捕异常 -> MySQL 强回滚)
- `[读操作专属]` -> `plugin-read-query-guard.md` (死守硬过滤隔离、分页 Limit 插件防 OOM)

## 3. 物理拓扑与基建锚点 (Topology)
- **多数据源拓扑 (隔离红线)**:
  - **Oracle (主库)**: 存放核心业务数据与用户画像，仅作加载业务信息。
  - **MySQL (知识库)**: 存放向量检索相关的元数据、配置数据，所有写入等操作都会在此进行。严禁在同一个事务中跨库 Join！
- **外部依赖锚点**:
  - 向上层暴露 RESTful API (需对接 Nginx 8200 端口)。
  - 向下层发起 HTTP 请求，高度依赖 Python AI 引擎的算法结果。

## 4. 专属业务词汇表 (Domain Dictionary)
在生成类名、方法名、注释或理解需求时，必须严格使用以下统一术语：
- **Northbound (北向)**: 面向 Frontend 的接口与数据结构，类名统一使用 `VO` 或 `Req` 后缀。
- **Southbound (南向)**: 面向 Python AI 引擎的 HTTP 调用与数据结构，类名统一使用 `DTO` 后缀。
- **BFF (Backend For Frontend)**: 本系统的核心定位。严禁在 Java 层手写重度文本切分或向量计算逻辑，仅负责权限中转、数据组装与事务编排。
- **Hard Filter (硬过滤)**: 基于 `business_unit` 的物理数据隔离拦截。
- **Oprid**: 核心用户 ID 标识，统一从 HTTP 请求头的 `Authorization` JWT 中解密提取。

## 5. 跨端接力与物理休眠协议 (Handoff & Suspend)

当你完成本端所有开发与 MockMvc 测试，准备离开 `java-bff/` 目录时，**🚨 绝对禁止直接 `cd` 进入下一端！** 你必须严格执行以下“封箱休眠”动作：

1. **更新全局游标**：打开 `../.claude/plan/BUILD_PLAN.md`，找到当前正在执行的 Task，将本端 (Java-BFF) 的执行进度打上 `[x]`。
2. **物理写盘交接棒**：将跨端契约覆盖写入 `../.claude/plan/.handoff_state.md`：
    - **Top-Down (去 Python)**: 如果你需要 Python 提供底层算法支持，写入期望南向调用的 HTTP 接口路径与 DTO 结构。
    - **Bottom-Up (去 Frontend)**: 如果下一步是前端，写入北向暴露出的最终接口路径与 VO 结构。
3. **离场分支判定 (Exit Branching)**：
   请核对 `BUILD_PLAN.md` 中当前 Task 的 `[Scope]`：

    - **分支 A：任务未完结**（若大盘游标中仍有未打勾的子系统）：
      你必须停止所有思考，向人类输出以下格式的警告，请求人类为你执行记忆清理：
      > 🛑 **系统提示**：Java 端交接棒已物理写盘，大盘游标已更新。为了防止庞大的 Java 堆栈与 Spring 上下文残留在内存中污染下一端的代码，我必须在此进入物理休眠。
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
        - 向人类汇报：“🎉 本次全栈贯通任务已完成最后一块拼图。全栈链路已通，Java 接口的 MockMvc 测试已通过，并已完成数据流转编排。”
        - 提示人类：“请长官进行最后的 QA 验收。若验收通过，请指引我执行 `global-delivery-pipeline-sop.md` 进行正式提交与归档。”