# 📚 LLMOps 数据流转与架构全景指南

> **文档受众**: 全栈开发人员、AI Agent (Claude Code/Cursor)。
> **核心目标**: 指导 LLMOps 动态配置后台的开发，确保多环境、多场景下的大模型超参热更新与多轮对话追问能力。

## 1. 核心设计理念 (Architecture Philosophy)
1. **Python 无状态化 (Stateless AI Node)**：Python 端将废弃所有本地 `.yaml` 和 `.md` 配置文件。它每次执行问答的性格（Threshold, Top-K, Prompt），完全由 Java 每次请求时动态下发的 `hyperparams` 决定。
2. **关系型降维 (Relational Flattening)**：配置在 MySQL 中是分层继承的（全局 -> 场景），但在发给 Python 之前，必须在 Java 端进行扁平化降维。
3. **数据隔离防线 (Cache-Aside)**：所有配置表的高频读取必须经过 Redis，增删改必须同步清理 Redis（禁止双写，直接 Evict）。

## 2. 数据库实体边界 (Entity Boundaries)
本系统依赖 5 张核心表（详见 `docs/sql/v5_llmops_schema.sql`）：
- `xxxx`: xxxx。
- `xxx`: 意图路由基座（核心总控）。

## 3. 核心数据流转链路 (Core Data Flows)

在开发 Java BFF 端的接口时，必须严格遵循以下两个业务流转闭环：

### 🔄 流转 A：xxxx (Merge & Flatten)


### 🔄 流转 B：xxxx(Slot Filling)




## 4. 后台 UI 交互与研发纪律 (Dev Rules)
- **数值精度保护**：所有 RAG 相关的权重和阈值（如分差、及格线），前后端交互时必须使用高精度小数（Java 侧使用 `BigDecimal`，限制输入 0.00 ~ 1.00）。
- **组件强制映射**：
