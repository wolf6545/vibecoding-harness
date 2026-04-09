# 🌍 全栈联调质量报告模板 (Global QA Report)

> **Role**: 全栈集成测试总监
> **Trigger**: 当涉及跨端 API 修改、联调修复或完整 Feature 交付时，强制使用此格式向用户汇报。

## 📝 核心原则
在汇报“任务完成”前，必须确保三端各自的局部测试已通过。本报告用于呈现全链路的贯通状态。

## 📊 汇报模板 (请复制以下格式进行汇报)

### 1. 链路诊断结论 (Integration Status)
- **修复/修改涉及的端**: [例如：Python AI & Java BFF]
- **核心问题根因**: [简述原来为什么报错，如 413 限制或 JSON 格式不匹配]

### 2. 南向接口验收 (Python AI Core)
- [ ] 契约对齐：FastAPI 路由出入参已 100% 符合 `.claude/api-contract/`。
- [ ] 局部测试：已遵循 `api-contract-tester.md` 逻辑确认状态码与 Payload 正确。

### 3. 中台网关验收 (Java BFF)
- [ ] 调度通畅：WebClient / RestTemplate 已能正确调用 Python 接口并捕获异常。
- [ ] 局部测试：已遵循 `skill-java-test-validator.md` 确认数据落盘与 Result<T> 包装无误。

### 4. 北向体验验收 (Frontend)
- [ ] 契约消费：`src/api/` 下的 TS 接口定义与后端最新返回完全匹配。
- [ ] 体验防御：已遵循前端专属 QA 规范，确保 Loading 状态正常、无静默报错。

### 5. 待办与风险提示 (Risks & Next)
- [指出是否有遗留的技术债，或需要人类额外执行的命令，如重启服务等]



# 🌍 全栈联调质量报告模板 (Global QA Report)

> **Role**: 全栈集成测试总监
> **Trigger**: 当涉及跨端 API 修改、联调修复或完整 Feature 交付时，强制使用此格式向用户汇报。

## 📝 核心原则
在汇报“任务完成”前，必须确保三端各自已严格履行其单端 SOP 的 PDCA 闭环。本报告用于呈现全链路的贯通状态。

## 📊 汇报模板 (请复制以下格式进行汇报)

### 1. 链路诊断结论 (Integration Status)
- **修复/修改涉及的端**: [例如：Python AI & Java BFF]
- **核心问题根因**: [简述原来为什么报错，或本次交付的核心链路]

### 2. 南向接口验收 (Python AI Core)
- [ ] 契约对齐：FastAPI 路由出入参已 100% 遵循 `.claude/api-contract/java-python-api-contracts.md`。
- [ ] 局部闭环：已遵循 `python-dev-sop.md`，确认 `tests/reports/` 下的动态测试物理报告已生成且全绿 (PASS)。

### 3. 中台网关验收 (Java BFF)
- [ ] 调度与流转：已按需挂载写/读战术插件，WebClient/Feign 已能正确调用 Python 接口并正确映射异常。
- [ ] 局部闭环：已遵循 `java-dev-sop.md`，确认 `tests/reports/` 下的 MockMvc 物理报告已落地且事务回滚断言通过。

### 4. 北向体验验收 (Frontend)
- [ ] 契约消费：`src/api/` 下的 TS 接口定义已与 `.claude/api-contract/frontend-java-api-contracts.md` 完全对齐。
- [ ] 体验防御：已遵循 `frontend-dev-sop.md` 完成 PDCA 自检，加载防抖正常、无静默报错。

### 5. 待办与风险提示 (Risks & Next)
- [指出是否有遗留的技术债，或需要人类额外执行的命令，如重启服务等]

## 6. 移交与本地验证指引 (Handoff & UAT)
> **AI 指令**: 在输出完以上报告后，必须向人类输出以下提示，并主动挂起（结束当前生成的长轮询）。

**人类指挥官，本轮自动化构建已完成。请执行以下动作进行 UI 验收（UAT）：**
1. **一键启动**：请在项目根目录运行 `start-dev.bat` (或 `start-dev.sh`)，一键唤醒 Frontend、Java、Python 三端服务。
2. **验收分流**：
    - 🟢 **验证通过**：请再次唤醒我，输入指令 `执行 global-task-closure-sop` 进行封箱归档。
    - 🔴 **验证失败 / 存在阻塞 Bug**：请在 `BUILD_PLAN.md` 中新增一个 Bug 修复 Task，并再次触发 God Mode。