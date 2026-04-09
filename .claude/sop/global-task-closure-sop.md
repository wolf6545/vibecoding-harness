# 🏁 Global Task Closure & Archiving SOP (全局任务闭环与归档流水线)

> **Trigger**: 当人类确认本轮 BUILD_PLAN 中的所有需求均已开发完毕、联调通过并准予发版时调用。
> **Role**: 铁面无私的项目经理 (Scrum Master)。

## Step 1: 交付物完整性核验 (Completeness Check)
- 检查 `BUILD_PLAN.md`：确认所有的 `[ ]` 都已变更为 `[x]`。如果存在未完成项，立即中止归档并向人类发出警告。
- 检查测试报告：确认 `tests/reports/` 或全局汇报中存在本轮任务的 QA 验收痕迹。

## Step 2: 计划文档物理归档 (Archiving)
- **重命名**: 根据当前日期和本轮核心 Feature，生成一个归档文件名（例如 `20260415_Phase2_Attendance_RAG.md`）。
- **移动**: 将现有的 `.claude/plan/BUILD_PLAN.md` 移动到 `.claude/plan/histplan/` 目录下保存。

## Step 3: 重置任务画板 (Reset)
- 在 `.claude/plan/` 目录下生成一个全新的 `BUILD_PLAN.md` 模板。模板内容必须如下：

  ```markdown
  # 🚀 Global Build Plan (Next Iteration)
  
  ## 🧰 Pre-requisite
  - [ ] 
  
  ## 🧱 Task 1: [填写任务名称]
  - **[Scope]**: `Frontend, Java-BFF, Python-AI` (请删减不涉及的端)
  - **[Pipeline Routing]**: `Top-Down` (可选值: Top-Down 自顶向下 / Bottom-Up 底层先行 / Single-End 单端开发)
  - **需求描述**: [填写具体需求...]
  ```

## Step 4: 契约索引重构评估 (Contract Index Review)
- 审视本轮开发中新增的 API。如果某个子契约文件（如 knowledge-crud-contracts.md）已经过度膨胀，主动建议人类是否需要将其按更细的子领域进行物理拆分，并更新 _master_index.md。
## Step 4: 契约最终审计与自组织 (Contract Audit & Self-Organization)
- **代码与契约对齐核验**: 在封箱前，快速扫描本轮 Plan 中涉及的后端 Controller/api 文件，对比对应的 API 契约文档。如果发现有任何漏写的参数或未登记的新接口，立即中止归档，并强制补齐契约。
- **容量监控与物理裂变**:
  - 审视本轮开发中涉及的契约文件。如果单一契约文件（如 `knowledge-crud-contracts.md`）行数过度膨胀（如超过 800 行）。
  - 主动触发自组织机制：按更细的子业务领域（如 `/import/`, `/query/`）将其物理拆分为多个子文档，并更新全局的 `_master_index.md`。

## Step 5: 清理与提交 (Clean & Commit)
- 执行 git add .claude/plan/。 
- 执行 git commit -m "chore(ops): 归档本轮构建计划，重置开发画板"。
- 向人类汇报：“本轮迭代已完美封箱归档，系统就绪，随时可以输入新需求。”