# 🚀 Global Build Plan: Next Iteration

## 0. 🧱 物理内核约束 (Kernel Constraints - CRITICAL)
- **禁止自主规划**: `BUILD_PLAN.md` 是唯一规划源。
- **禁用虚拟工作树**: 所有操作必须在当前物理目录进行，严禁执行 `git worktree`。
- **隔离执行**: 禁止读取或调用 `.claude/skills/` 之外的任何非官方扩展指令。
- **宪法依从**: 强制遵守根目录 `CLAUDE.md`。

---

## 🧠 强制上下文加载 (Context Bootstrap)
1. `CLAUDE.md`
2. `.claude/context/business-architecture.md`
3. `.claude/plan/.handoff_state.md`（如存在有效交接）
4. 对应端目录下的 `CLAUDE.md`

---

## 🎯 当前任务大盘

> **AI 指令**: 请等待人类输入新的任务需求，或从 git status 中观察是否有未处理的变更。

暂无待办任务。请人类指挥官下达新的开发指令。

---

## 📋 任务归档历史
- `histplan/BUILD_PLAN-2026-04-09-Hotfix-AuditBug.md` - 知识资产审计 Bug 修复 (蛇形命名映射)
- `histplan/BUILD_PLAN-2026-04-09.md` - 审计仪表盘功能开发
- `histplan/BUILD_PLAN-2026-04-08.md` - 上一轮迭代