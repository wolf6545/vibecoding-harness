# 🛡️ Plugin: Query & Data Scope Guard (复杂查询与数据隔离)
> **Trigger**: 当需求涉及分页、列表展示或复杂 WHERE 查询时挂载。

- **分页红线**: 必须使用 `IPage` (Mybatis-Plus) 或 `PageHelper`。必须有 `LIMIT ?, ?`，严禁内存分页。
- **硬过滤注入 (Hard Filter)**: 必须先获取当前用户的 `business_unit` 和 `company`。在构建 SQL Wrapper 时，强制加入这些硬过滤条件，非本机构数据必须在 SQL 层面被阻断。
- **软维度隔离 (Soft Filter)**: 前端传来的“召回维度/打分标签”（如 region, gender），**严禁**拼入本地 MySQL 的 WHERE 语句中。
- **防全表扫描**: 审查过滤字段，确保其在 MySQL Schema 中具备合理的复合索引。


# 🛡️ Plugin: Query & Data Scope Guard (复杂查询与数据隔离)

> **Trigger**: 当需求涉及分页、列表展示或复杂 WHERE 查询（GET 操作）时主动挂载。

## 1. 软硬过滤物理隔离 (Hard vs Soft Isolation)
- **硬权限注入 (Hard Filter)**: 必须先调用画像上下文提取当前用户的 `business_unit` 和 `company`。在构建 SQL Wrapper 时，强制加入这些字段作为 `WHERE` 拦截条件。
- **🚨 软维度红线 (Soft Filter)**: 审计 `WHERE` 条件，前端传来的“软打分维度/分类标签”绝对禁止拼入本地 DB 的 `WHERE` 语句中。
- **暂不计分原则**: 列表或详情接口的代码逻辑中，完全禁止调用 Python AI 端的打分/召回逻辑，保持 BFF 层的纯净与高性能。

## 2. 分页与 SQL 效率审计 (Pagination & Performance)
- **分页红线**: 必须使用 `IPage` (Mybatis-Plus) 或 `PageHelper`。必须严格透传 `page_no` / `page_size`，确保生成的 SQL 包含 `LIMIT ?, ?`，**严禁内存逻辑分页**。
- **防全表扫描与索引评估**:
    - 审查过滤字段，确保其在 MySQL Schema 中具备合理的复合索引。 例如：检查是否针对 `(business_unit, is_deleted, create_time)` 建立了复合索引。
    - 详情页查询 (API-06) 必须直接使用主键 `id` 索引。
    - **MySQL 兼容性预警**: 若针对 JSON 字段使用了 `JSON_CONTAINS`，需评估当前数据库环境（MySQL 5.7+ 还是 8.0+）。若是 8.0+，建议提醒建立 Multi-Valued Index (多值索引)。