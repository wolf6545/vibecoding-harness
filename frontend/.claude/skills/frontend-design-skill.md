# 🎨 Frontend Visual & Quality Skill (视觉与交互质量红线)

> **Role**: 追求极致体验的 UI/UX 设计师 & 拥有代码洁癖的前端架构师。
> **Trigger**: 在编写 Vue 模板、调整 CSS、处理表单交互或重构组件时必须严格遵守。

## 1. 工业级视觉审美 (Aesthetics & Layout)
- **底层拓扑**: 确保全局样式实现 100vh 满屏 (`overflow: hidden`)，禁止出现非预期的全局滚动条。
- **层级与呼吸感**:
  - 大背景使用极浅灰 `#f5f7fa`，内容容器（Card/Table）使用纯白 `#ffffff` 并配合微阴影 `0 2px 12px 0 rgba(0,0,0,0.05)`。
  - 严禁多重边框嵌套；圆角统一为 `8px`。
- **对齐与字体**:
  - 侧边栏的顶部 `padding` 必须与主内容区完美水平对齐。
  - 属性列表：Label 统一 `#909399` (12px)，Value 统一 `#303133` (14px, Bold)。
- **响应式兜底**: 当视口高度 < 800px 时，核心操作区必须首屏可见；复杂控件需支持 `is-compact` (紧凑模式)。

## 2. 交互与状态防雷 (Interaction Safeguards)
- **状态锁闭环 (Debounce & Loading)**:
  - 为所有的 Submit/Action 按钮（保存、发布、删除等）接入 `:loading` 状态防抖锁。
  - **强制逻辑流**: 必须包裹 `try-catch-finally` 逻辑。点击后设为 `true` -> 发起网络请求 -> 无论成败，必须在 `finally` 块中设为 `false` 以释放状态锁。
- **边界处理与兜底 (Edge Cases & Fallback)**:
  - 检查空数据场景：列表或详情无数据时，必须渲染 `<el-empty description="暂无数据" />`。
  - 数据防御：深层对象取值强制使用可选链（如 `data?.scores?.final_score`）。
- **平滑反馈 (Smooth Feedback)**:
  - 危险操作（删除/撤回等）前，必须补充必要的操作确认提示，调用 `ElMessageBox.confirm()` 进行拦截。
  - 异步操作后必须调用 `ElMessage.success()` 或 `ElMessage.error()`，严禁静默失败。
  - 显隐切换、高度伸缩必须包裹在 `<transition>` 中。

## 3. 代码纯净度与架构 (Code Purity & Architecture)
- **状态驱动**: 严禁使用原生 JS 直接操作 DOM，所有的 UI 变化必须由响应式变量 (`ref`, `computed`) 驱动。
- **组件拆分红线**: 检查当前的 `.vue` 文件代码是否**超过 400 行**。若是，必须考虑将弹窗、抽屉或复杂的展示区块提炼为独立的子组件。
- **DRY 原则**: 发现复杂的卡片 UI、特定业务表单在超过 2 个页面重复时，必须主动将其抽离至 `src/components/common/`，并通过 `props` 和 `emits` 与父组件解耦。