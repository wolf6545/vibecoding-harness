# ☕ Java BFF API Development SOP (接口开发流水线)

> **Goal**: 规范单端接口开发节奏，并在关键节点挂载 JIT 战术插件，最终通过强有力的 Mock 测试完成闭环交付。

## Phase 1: 契约获取与底座建模 (Plan & Model)
- 强制前往全局 `../../.claude/api-contract/` 读取北向与南向接口契约。
- 遵循 `skills/java-core-base-skill.md` 编写 Controller 壳、VO、DTO、Entity (DO)，配置好 JSON TypeHandler 与数据脱敏。

## Phase 2: 核心业务编排 (Do & Orchestrate)
> **根据当前开发的接口类型，按需挂载战术插件 (JIT)：**
- **IF (POST / PUT / DELETE)**: 立即加载 `skills/plugin-write-tx-sandwich.md`，实现带事务回滚的跨服务强一致性写逻辑。
- **IF (GET 分页/详情)**: 立即加载 `skills/plugin-read-query-guard.md`，实现带硬过滤拦截的 SQL 构建。

## Phase 3: 强制本地审计与动态 Mock 测试 (Check) - [交付核心]
接口编写完成后，必须通过代码自检并编写自动化测试：
1. **未追踪文件扫描**: 检查是否有遗漏追踪的类，执行 `git add`。
2. **MockMvc 动态测试**:
  - 编写 Spring Boot 单元测试，使用 `MockMvc` 模拟前端请求，使用 `Mockito`/`WireMock` 拦截并模拟 Python 端返回。
  - **必测链路**: 必须包含 1) 成功链路；2) **Python 端报错 500 链路 (必须断言本地 MySQL 事务回滚成功，无脏数据产生)**；3) 权限/参数非法链路。

## Phase 4: 契约同步与物理报告闭环 (Act)
- 若 Phase 3 测试失败，自行分析报告并修正代码，重新 Check。
- **[强制契约同步 (Critical)]**: 测试 PASS 后，必须立即将当前 Controller 中新增或修改的 API 路由、出入参模型（VO/DTO 字段类型与必填校验）同步写入全局契约文档（如 `../../.claude/api-contract/` 下的文件）。绝对禁止带着未登记的黑盒 API 结束任务。
- **物理落地**: 在执行测试和 `EXPLAIN` 分析后，必须在 `tests/reports/` 目录下生成 `Task_XXX_Report.md`。
  - 内容必须包含：`Request Data`, `Mocked AI Response`, `DB State (回滚断言)`, 以及 `EXPLAIN 分析结果`。
- **交付闭环**: 确认测试报告落地、契约同步且无异常后，向人类汇报“自测完成，契约已同步，请查看报告”。获得许可后执行 `git commit`。