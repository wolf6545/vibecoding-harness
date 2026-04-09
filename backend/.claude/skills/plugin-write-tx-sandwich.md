# 🔌 Plugin: Write Transaction & Sandwich Pattern (写操作事务与三明治防线)

> **Trigger**: 当需求涉及任何修改操作（POST新增、更新、物理/逻辑删除等）时主动挂载。

## 1. 链路分流决策 (Routing Decision)
在编写逻辑前，必须明确当前写操作的边界：
- **场景 A (纯本地写)**：仅涉及 Java 与 MySQL/Oracle 的交互。
- **场景 B (跨系统同步写 - 三明治防线)**：既要落盘本地 DB，又要同步给 Python AI（要求极强的一致性，如知识增删改）。
- **场景 C (跨系统异步委派 - 状态机防线)**：Java 仅负责创建任务凭证，后续重度 ETL 由 Python 异步后台执行（如大文件批量导入预检）。

---

## 2. 场景 A：纯本地事务防线 (Local DB Only)
- **执行标准**: 必须在 Service 层使用 `@Transactional` 包裹。确保所有 DML 操作在同一个事务周期内，失败则抛出 `BusinessException` 触发回滚。

## 3. 场景 B：BFF “同步三明治”防线 (Sync Sandwich Pattern)
> 针对需要调度外部 Python API 的同步操作，严格遵循以下顺序：
- **Step 1 (主键前置)**: Java 端前置生成 UUID。
- **Step 2 (南向同步调度)**: 携带主键，向 Python 发起同步 HTTP 调用。
- **Step 3 (异常阻断与落盘)**: 只有确认 Python 端写入成功后，才执行本地 Mybatis-Plus 的落盘！若外部超时或失败，绝对禁止写入本地 DB！
- **异常红线**: 严禁吞没外部调用异常，必须抛出以触发外层物理回滚。

## 4. 🚨 场景 C：BFF “异步委派”防线 (Async Delegation Pattern - CRITICAL)
> 针对耗时任务（如 Python 需要大模型解析 PDF/批量 Excel），绝对禁止使用场景 B 的同步三明治！
- **时序红线 (Transaction Barrier)**:
  1. 必须**先将任务记录 (Task) INSERT 到数据库并确保事务提交/数据落盘**。
  2. **绝对禁止**将调用 Python 的 HTTP 动作包在刚才的主表 `@Transactional` 中！你可以通过分离 Service 方法、或手动调用 Mapper `insert` 后再发起网络请求。
  3. 拿到 Python 的 ACK 响应（如 `{"status": "processing"}`）后，直接给前端返回 TaskID。
- **原因背书**: 如果不先提交本地事务就调 Python，Python 的后台异步任务执行完毕试图反写 MySQL 时，会因不可重复读或行锁导致 `RecordNotFound` 异常。

## 5. 缓存一致性红线 (Cache Coherence)
- 若写操作涉及系统配置（如领域字典、意图基座），在执行 Update/Delete/Insert 成功后，必须同步使用 `@CacheEvict` 或手动操作 RedisTemplate 清除对应的缓存，严防脏数据读取。