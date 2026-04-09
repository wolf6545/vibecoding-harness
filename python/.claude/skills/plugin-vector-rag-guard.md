# 🤖 Plugin: Vector DB & RAG Integrity Guard (向量资产与检索插件)

> **Trigger**: 凡涉及 Qdrant 写入/删除、混合搜索、或调用 Embedding 节点的任务主动挂载。

## 1. 文本组装与双轨向量生成 (Upsert & Hybrid Vector)
针对写入 (Upsert) 场景，必须满足以下硬性指标：
- **业务文本组装 (Critical)**: 写入前，必须从 metadata 中提取字段，严格按此格式组装富文本：`embed_text = f"标准问：{standard_q}\n相似问：{' | '.join(similar_list)}"` (若无相似问，则直接为 `standard_q`)。严禁擅自改变拼接逻辑。
- **双轨特征 (Hybrid)**: 必须同时生成 Dense Vector 和 Sparse Vector，**必须调用** `core/rag/embeddings.py` 中的对应方法，严禁手写调用大模型 API。
- **命名向量组装**: 组装 `PointStruct` 时，向量名称必须严格对应：`{"text-dense": ..., "text-sparse": ...}`。

## 2. 底层驱动与边界 (Driver & Deletion)
- **资产复用**: 
- **异常优雅化 (Delete)**: 尝试删除不存在的 point_id 时，必须实现幂等性处理（返回成功或静默，不抛出 500）。
- **ID 严禁篡改**: 