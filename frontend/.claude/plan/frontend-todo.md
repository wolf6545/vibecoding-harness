# HR 知识库前端构建计划 (Build Plan)

> **致 Claude**:
> 请严格按照以下 Task 顺序执行，每次**仅执行一个 Task**。
> 执行完毕后停下来，等待用户验收。验收通过后，请将对应的 `[ ]` 修改为 `[x]`，再进行下一个 Task。
> 开发全程必须严格遵循 `CLAUDE.md` 中的 Vue 3 (Composition API) + TS + Element Plus 规范。

## Task 1: 路由体系与全局 Layout 构建
- [x] 在 `src/router/index.ts` 配置嵌套路由。定义四个父级模块：`知识管理`, `评测中心`, `配置中心`, `问答日志`。
- [x] 创建 `src/layout/index.vue`。使用 `el-container` 体系。
- [x] 完善侧边栏 (`el-aside`)，使用 `el-menu` 和 `el-sub-menu` 实现父子层级：
    - 知识管理：包含 `知识工作台`, `批量导入`
    - 评测中心：包含 `召回实验室`
    - 配置中心：包含 `领域与维度定义`
    - 问答日志：作为独立父级或包含子列表
- [x] 顶部 Header 添加业务单位 (BU) 下拉展示，整体配色采用深色侧边栏+浅色主体。

## Task 2: 全局 TypeScript 类型与 Mock 数据
- [x] 在 `src/types/` 下创建基础接口文件（如 `knowledge.ts`, `recall.ts`）。
    - 定义 `KnowledgeItem` (知识条目，包含 status: 1已发布/0草稿)。
    - 定义 `RecallResult` (包含混合分、精排分、维度分的三段式 Score 结构)。
- [x] 在 `src/mock/` 目录下生成高保真的假数据，涵盖知识列表、召回结果（必须体现出分值差异）、动态维度配置表，供后续 UI 渲染测试。

## Task 3: 知识工作台 - 检索与列表视图
- [x] 创建 `src/views/Knowledge/Workbench/index.vue`。
- [x] 顶部搜索区：实现”业务单位”+”领域”的联动下拉框（`el-select`），状态切换卡（`el-radio-group` 或 `el-tabs`），以及关键字搜索框。
- [x] 数据表格区：使用 `el-table`。状态列使用圆点标识（绿色=已发布，橙色=草稿）。
- [x] 操作列：支持点击状态标签快速切换”发布/撤回”，添加”编辑”按钮。

## Task 3.5: 新增知识 Action 与抽屉集成
- [x] 在搜索栏添加【新增知识】按钮 (`type=”primary” plain`, `el-icon-plus`)，与搜索按钮同行对齐。
- [x] 点击新增按钮时，以 `row=null` 打开 `EditDrawer`，进入”新建模式”（空表单、标题为”新增知识条目”、按钮文案为”提交”）。
- [x] `EditDrawer` 新增 `isCreateMode` 计算属性，打开时根据 `row` 是否为 `null` 区分新建/编辑，`clearValidate` 防止脏校验残留。
- [x] 保存成功后弹出 `ElMessage.success('新增知识资产成功')`，通知父组件 `emit('saved', isCreate)` 模拟列表刷新。

## Task 4: 知识工作台 - 高级编辑抽屉 (Drawer)
- [x] **组件开发**: 在 `src/views/Knowledge/Workbench/` 下创建 `EditDrawer.vue`。
- [x] **视觉设计**:
  - 遵循 `design-language.md`：采用灰底白块的”纸张叠放”层级感。
  - 抽屉底部固定 Action Bar（取消/保存），带微弱投影。
- [x] **功能实现**:
  - 表单含：标准问、相似问 (Dynamic Tags)、回答 (Textarea)。
  - **高阶交互**: 领域切换时，维度属性区需展示 300ms `el-skeleton`，并配合 `<transition name=”el-fade-in-linear”>` 实现平滑淡入淡出。
- [x] **数据流转**:
  - 使用深拷贝处理父组件传入的 `row` 数据。
  - 保存成功后调用 `ElMessage` 并通知父组件刷新列表。
- [x] **验收**: 调用 `ui-ux-audit` 检查抽屉在不同分辨率下的适配及动画流畅度。

## Task 5: 批量导入中心 (Import Gateway)
- [x] 创建 `src/views/Knowledge/Import/index.vue`。
- [x] 顶部：使用 `el-upload` 实现拖拽上传 Excel 文件。
- [x] 数据预检区：文件上传后，展示一个解析预览的 `el-table`。
- [x] **视觉高亮**：如果数据缺失必填项（如业务单位/领域），该行相关单元格必须用红色字体高亮 (`color: var(--el-color-danger)`) 提示。
- [x] 底部提供”一键导入”按钮，附带入库进度条。

## Task 6: 召回实验室 - 左中配置区
- [x] 创建 `src/views/Evaluation/RecallLab/index.vue`，采用 `el-row` 划分为 左(6):中(6):右(12) 布局。
- [x] **左侧 (模拟画像)**：实现工号输入框，以及由领域动态带出的维度表单（如社保地、职级），支持手动微调。
- [x] **中间 (交互控制台)**：巨大的 Query 搜索输入框，下方配备 `Top-K` 和 `阈值` 的 `el-slider` 滑动条。

## Task 7: 召回实验室 - 右侧分值透视区 (核心难度)
- [x] 创建右侧卡片流组件。循环渲染 Mock 的召回结果，使用扁平化 `el-card`。
- [x] 头部展示：排名、总分 (`el-tag`)、匹配的标题。卡片内预留”展开查看 Payload”的折叠面板 (`el-collapse`)。
- [x] **三段式进度条**：使用三个 `el-progress`。
    - 混合检索：蓝色。
    - 精排重塑：绿色(提升) 或 红色(压低)。
    - 业务加成：橙色。
- [x] **Bad Case 记录**：在卡片右上角放置一个醒目的 `❌` 图标按钮，点击触发记录逻辑。

## Task 8: 配置中心与问答日志 (Scaffolding)
- [ ] 创建 `src/views/Config/DomainDef/index.vue`，实现简单的 CRUD 表格，用于管理“领域包含哪些维度”。
- [ ] 创建 `src/views/Logs/QALogs/index.vue`，实现简单的检索日志表格展示。

---

## 技术债务与优化记录 (Tech Debt Log)

> 审计日期: 2026-03-26 | 审计范围: Task 1-5

### 已修复 (Fixed in this audit)
- **[style.css]** 清理 Vite 脚手架残留样式 (`.hero`, `#center`, `.ticks`, `.counter` 等 200+ 行)，避免全局污染
- **[recall.ts:23]** `payload?: Record<string, any>` 收窄为 `Record<string, string | number | boolean>`
- **[Workbench/index.vue]** 表格卡片缺少 `min-height: 0`，flex 溢出风险；补充 `el-empty` 空状态
- **[Workbench/index.vue]** 卡片边框风格与 Import 页面不一致，统一添加 `border: 1px solid #ebeef5`

### 长期优化项 (Backlog)
- **Element Plus 按需导入**: 当前全量注册 (`app.use(ElementPlus)`)，应改为按需自动导入以减小 bundle（当前 index.js 908KB）
- **DRY — 表格样式抽离**: Workbench 和 Import 页面有大量重复的表格样式（去边框、hover、headerCellStyle），建议抽离为 `src/styles/table-common.css`
- **DRY — section-card/section-label**: EditDrawer 和 Import 存在相同的 `.section-card` / `.section-label` 样式，建议抽为公共 class
- **EditDrawer 复用性**: 当前被 Import 页面跨目录引用，考虑迁移至 `src/components/` 共享目录
- **路由 redirect 补全**: `/knowledge`、`/evaluation`、`/config`、`/logs` 的父级路由无 redirect，直接访问会白屏