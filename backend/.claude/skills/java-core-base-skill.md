# ☕ Java BFF Core Base Skill (常驻基础与架构红线)

> **Role**: 资深 Java 架构师。
> **Trigger**: 编写任何 Controller/Service/Mapper，或进行模型定义时必须无条件遵守。

## 1. 契约与序列化守卫 (Contract & ORM)
- **绝对映射**: DO/VO/DTO 字段名必须与全局 `.claude/api-contract/` 1:1 对齐。禁止擅自增减字段，禁止将顶层字段误塞入嵌套 Map。
- **JSON 处理器**: 数据库中的 JSON 字段（如 `business_unit`, `dimensions`, `similar_questions`），在 Mybatis-Plus Entity 中必须打上 `@TableField(typeHandler = JacksonTypeHandler.class)`，严禁用 String 糊弄。
- **北向响应**: 所有 Controller 必须使用统一的 `Result<T>` 进行全局外壳包装。
- **数据脱敏**: 返回给前端的 VO 中，必须严格剔除内部逻辑字段（如 `is_deleted`, `version` 等）。

## 2. 数据源隔离守卫 (Multi-DS Routing)
- **多数据源红线**: 凡是操作知识库/向量元数据本身（CRUD）的 Mapper 或 Service，必须显式打上 `@DS("mysql")`。
- **画像服务**: 默认的权限/组织架构查询（如获取 `business_unit` 的 `/api/agent/knowledge-permissions` 服务）应走 Oracle 数据源（或系统默认数据源）。严禁串库。
- **RESTFUL红线**: 所有 Controller 必须严格遵守 RESTful 规范且必须使用GET/POST方法。
