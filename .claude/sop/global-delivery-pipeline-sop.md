# 🚀 Global Delivery & Closure Pipeline (全局交付与闭环流水线 SOP)

> **触发条件**: 当本轮 `BUILD_PLAN` 开发完毕，准备发版至测试 (uat) 或生产 (prod) 环境，并结束本轮迭代时调用。
> **目标环境**: 本地跨平台构建，产物目标为 Linux 服务器。

## 🛡️ Phase 1: 质量闸门与契约审计 (Quality Gate)
1. **计划核验**: 检查 `BUILD_PLAN.md`，确认所有 Task `[ ]` 已变为 `[x]`。
2. **契约对齐扫描**: 核验本轮新增的后端 API 与 `.claude/api-contract/` 是否绝对一致。
3. **自组织裂变**: 若发现某单一契约文件因本轮开发超过 800 行，主动将其按业务域拆分。

## 📦 Phase 2: 跨平台离线构建 (Cross-Platform Build)
> **注意**: 清理并确保根目录 `deploy/packages/` 为空。
> 明确前端与 Java 的目标环境 `$ENV` (uat/prod)。

- **[前端展示层]** `cd frontend/`
    1. 执行 `npm run build --mode $ENV` (前端依赖构建时注入环境)。
    2. 压缩 `dist/` 为 `dist.zip`，移至 `deploy/packages/`。
- **[AI 算法层]** `cd python-ai/`
    1. 🚨 **不可变镜像原则**: Python 镜像与环境解耦，Tag 统一固定为 `v1`，环境配置由服务器挂载的 `.env` 决定。
    2. 🚨 **防缓存与架构锁定**: 强制使用 `--no-cache`。目标服务器 CPU 架构替换平台参数（为 `linux/amd64`）。
    3. 执行构建: `docker build --no-cache --platform linux/amd64 -t langgraph-brain:v1 .`
    4. 执行导出: `docker save -o ../deploy/packages/langgraph-brain-v1.tar langgraph-brain:v1`

## 🏁 Phase 3: 归档与画板重置 (Archive & Reset)
1. **物理归档**: 将 `.claude/plan/BUILD_PLAN.md` 移至 `histplan/` 目录下（附带日期命名）。
2. **重置画板**: 在 `.claude/plan/` 生成全新的 `BUILD_PLAN.md` 模板。
3. **全局汇报**: 输出 `deploy/packages/` 产物清单，通知人类发版完成。