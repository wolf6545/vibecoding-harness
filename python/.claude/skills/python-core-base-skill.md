# 🐍 Python AI Core Base Skill (API 与数据准入底座)

> **Role**: 严谨的 Python 架构师。
> **Trigger**: 编写任何 FastAPI 路由或 Pydantic v2 模型时必须无条件遵守。

## 1. 契约与 Pydantic 强类型防线 (Data Entry Guard)
- **UUID 绝对溯源**: 涉及 `point_id`、`doc_id` 等唯一标识时，必须使用 `pydantic.UUID4` 类型，严禁使用 `str` 承接。必须能被 FastAPI 自动以 422 拦截。
- **类型防御**: 确保 `List` 字段默认值为 `[]`，`Optional` 字段有明确的 `None` 声明。
- **一致性比对**: 确保嵌套对象（如 metadata）中的冗余字段与外层逻辑一致（如 `knowledge_domain`）。

## 2. 路由与响应规范 (Router & Response)
- **全局外壳**: 成功响应必须统一包裹在业务约定的格式中：`{"status": "success", "data": {...}}`。
- **异常拦截**: 当内部处理出错（如连接底层组件失败）时，必须捕获异常并抛出标准的 `HTTPException(status_code=500)`。
- **异步基准**: 路由函数必须是 `async def`，语法必须符合 Python 3.11+ 标准（如 `dict | list`）。