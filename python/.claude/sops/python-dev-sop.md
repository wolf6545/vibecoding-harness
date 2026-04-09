# 🐍 Python AI API Development SOP (接口开发流水线)

> **Goal**: 规范单端开发，JIT 挂载向量逻辑，并在交付前严格贯彻 PDCA 闭环测试。

## Phase 1: 契约获取与底座建模 (Plan & Model)
- 强制前往全局 `../../.claude/api-contract/` 读取南向接口契约。
- 遵循 `skills/python-core-base-skill.md`，定义带有 `pydantic.UUID4` 强校验的 Request/Response Model 和 FastAPI 路由壳。

## Phase 2: 逻辑实现与按需编排 (Do & Orchestrate)
> **根据当前开发的接口类型，按需挂载战术插件 (JIT)：**

- **判定 1 (元数据解析)**: 若涉及获取领域 (Domain) 或字典列表，请直接通过 aiomysql 或 db_manager 查询 MySQL 配置表，严禁去读旧的 Markdown YAML 头部。
- **判定 2 (向量态 - 知识注入与检索)**: 若涉及 RAG 知识点写入、删除或召回 (`/qdrant/...`)，**立即加载 `skills/plugin-vector-rag-guard.md`**，完成文本组装与双轨向量存储。
- **判定 3 (关系态 - 纯本地状态机)**: 若仅涉及纯本地 MySQL 的状态更新或简单查询，遵循基础规范操作，禁止越权调用向量驱动或过度设计。

## Phase 3: 强制动态审计与物理报告 (Check) - [PDCA 核心验证]
API 编写完毕后，必须在当前目录下编写并在内存中运行自动化测试：
1. **测试构建**: 引入 `fastapi.testclient.TestClient`。若涉及大模型，必须使用 `unittest.mock` 对底层组件进行隔离 Mock。
2. **必测断言**:
    - 传入非法 ID（如 `"java-uuid-001"`），断言必须返回 `422 Unprocessable Entity`。
    - 漏掉必填字段，断言 422。
    - 成功链路断言，返回结构必须包含 `status: success`。
3. **物理落地**: 测试完成后，**无论成败，必须**在 `tests/reports/` 目录下生成 `Task_XXX_Report.md`，记录 Request/Response 样例与断言结果。

## Phase 4: 交付闭环 (Act)
- 若 Phase 3 测试失败，自行分析报告并修正代码，重新 Check。
- **[强制契约同步 (Critical)]**: 测试 PASS 后，必须立即将当前新增或修改的 API 路由、出入参模型（Pydantic Models）同步写入全局契约文档（如 `../../.claude/api-contract/` 下的文件）。绝对禁止带着未登记的黑盒 API 结束任务。
- 确认物理报告落地、契约同步且全部 PASS 后，执行静态代码检查 (`ruff`/`flake8`等)。
- 确认无误后执行 `git commit`，结束当前任务。