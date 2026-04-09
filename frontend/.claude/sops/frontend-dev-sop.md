# 🖼️ Frontend Component Development SOP (前端组件开发标准作业程序)

> **Goal**: 独立在前端环境内，将需求转化为高还原度、强交互的 Vue 3 组件，并严格落实本地自测闭环 (PDCA)。

## Phase 1: 契约与类型先行 (Plan)
- 前往全局 `../../.claude/api-contract/` 读取对应业务的接口协议。
- 严格按照契约，在 `src/types/` 或 `src/api/` 下编写 TypeScript `interface`，严禁使用 `any`。
- **红线**: 严禁使用 `any` 敷衍，属性嵌套必须 100% 对齐契约。

## Phase 2: 构建与逻辑注入 (Do)
- 遵循 `skills/frontend-design-skill.md` 的视觉与交互红线，使用 Element Plus 搭建页面。
- **假数据注入**: 暂时不关心后端是否开发完毕。使用本地假数据 (Mock) 或 `ref` 初始值将页面撑起来，验证 `el-table`、`el-form` 等组件渲染符合预期。
- 为所有的异步动作按钮注入 Loading 状态锁和 `try-catch-finally` 闭环。

## Phase 3: 强制本地审计 (Check) - [戴明环核心]
> **代码编写完成后，必须对照 `frontend-design-skill.md` 主动执行以下自检：**
1. **视觉核查**: 缩小视口至 1366x768，确保表格/抽屉未崩坏；确认实现了灰底白卡。
2. **交互核查**: 脑内推演或实际点击，确认空数据有 `<el-empty>`，删除动作有 `confirm` 拦截。
3. **编译核查**: 运行 `npm run build`，确保没有 TS 报错。

## Phase 4: 交付闭环 (Act)
- 若 Phase 3 发现问题，自行修正并再次 Check。
- 确认无误后，执行 `git commit`，结束当前前端单端任务。