# 💧 Plugin: Memory Hydration & Metadata Guard (内存水合与元数据防腐)

> **Trigger**: 当处理 `registry.py` 或 `config_manager.py` 时主动挂载。

1. **废除 Markdown**: 绝对禁止从本地 `.md` 文件读取任何配置。
2. **基座拉取红线**: `sys_metadata_dict` 和 `domain` 必须使用 `aiomysql` 拉入内存。查询语句必须使用正确的字段名（需做驼峰到下划线的映射）。
3. **混合水合红线**: 严禁让上游 API 吐出冗余字段。必须在 `registry.py` 中，将 Redis 动态字典（权重）与内存静态字典（是否系统级/中文名）在 Python 内存中缝合成完整的 `RetrievalDimension` 对象。