\# Python AI Core - API Contracts (南向接口契约字典)

\> ***\*核心约束\****: 本文档是 Python 端与 Java BFF 端的唯一数据契约。
\> ***\*AI 指令\****: 在编写 FastAPI 路由和 Pydantic v2 模型时，必须***\*严格、一字不差\****地使用本文档中定义的字段名、类型和嵌套结构。

\## 1. 基础响应结构 (Base Response)
所有成功的 API 响应必须包裹在此结构中：
\```json
{
 "status": "success", // 固定为 "success"
 "data": {} // 具体的业务数据，可以是 dict 或 list
}



*注：失败时直接抛出 HTTP 状态码（如 422, 500）及 detail，不使用此结构。*

## **2. xxxx **

### **[API-01] xxxx**

- **Method / Path**: GET /xx/xxx/xxx/xxxx
- **Request**: 无入参。
- **Response Data (data 字段内容)**:

JSON

[
 {
  "domain_id": "xxx",  // string, 必填
  "domain_name": "xx",   // string, 必填
  "description": "xx..." // string, 可选
 }
]


