# 🌐 Frontend <-> Java BFF API Contracts (北向接口契约)

> **文档定位**: 本文档定义了前端 (Vue/React) 与 Java BFF 层进行交互的所有 HTTP 接口格式。
> **AI 指令 (对 Java 开发)**: 生成 Controller、VO (View Object) 和参数校验逻辑时，必须 100% 严格遵循本文档定义的路径、请求体和数据结构。特别是硬过滤字段与软维度字段的物理隔离。

## 0. 全局统一响应结构 (Global Response Wrapper)

所有向前端返回的接口（无论成功还是失败），必须被以下统一外壳包裹：

```json
{
  "code": 200,
  "message": "操作成功",
  "data": {}
}
```

注：code 为 200 表示业务处理成功，4xx/5xx 表示业务或系统异常；data 为具体业务数据，成功时返回对象或数组，失败时通常为 null。后续 API 定义中的 Response 仅展示 data 内部的结构。
模块一：xxx (xxx & xx)
[API-01] xx (xx) 列表
业务场景: 用于前端渲染全局导航栏或抽屉表单中的“xxx”下拉菜单。
Method / URL: GET /xxx/xx/xxxx
Request: 无
Response data 格式:

JSON


[
  {
    "domain_id": "xxx", 
    "domain_name": "xxx",   
    "description": "x、x" 
  }
]



> **Java 端实现红线**:


> **前端瀑布图渲染**:
> - 使用横向堆叠柱状图或甘特图组件
> - 每个节点耗时独立色块，支持 hover 显示毫秒数值
> - `polarization_score` 用环形进度条展示，越高表示检索结果越确定
