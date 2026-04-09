# 🐍 Plugin: Python Async & LLM Engineering Guard (异步与大模型工程红线)

> **Trigger**: 当开发涉及 FastAPI `BackgroundTasks`、异步数据库 IO 或调用大模型时主动挂载。

## 1. FastAPI 异步后台任务红线 (Background Tasks)
- **非阻塞原则**: 后台任务内部绝对禁止使用同步的 `time.sleep()` 或同步 HTTP 库（如 `requests`，除非封装在线程池中）。必须使用 `await asyncio.sleep()`。
- **上下文隔离**: 传给 `BackgroundTasks` 的对象必须是值传递（如文件字节流、临时文件路径）。严禁直接传递依赖 HTTP 生命周期的 `UploadFile` 对象，防止文件句柄在后台执行前被销毁。

## 2. 异步数据库反写红线 (Async DB IO)
- **连接池限制**: 必须使用 `aiomysql`（即项目中的 `db_manager.pool.acquire()`）。
- **后台事务闭环**: 在后台任务中执行 `UPDATE` 等反写操作时，必须正确获取 `async with conn.cursor()` 并保证 SQL 成功执行。

## 3. 大模型调用与结构化提取 (LLM Structured Output)
- **统一算力入口**: 任何大模型推理，必须使用 `core.simple_llm_factory.py`，严禁私自 `import openai` 或造轮子。
- **Schema 定义**: 必须使用 `Pydantic` 的 `BaseModel` 清晰定义输出结构，然后调用工厂的 `with_structured_output(Schema)` 获取解析器。
- **容错与退避 (Resilience)**: 批量调用 LLM 处理 PDF 块时，必须包含 `try-except` 和适当的重试机制，防止某一切片失败导致整个解析任务雪崩。