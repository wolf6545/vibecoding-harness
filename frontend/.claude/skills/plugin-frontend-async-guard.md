# ⏳ Plugin: Frontend Async & Lifecycle Guard (异步轮询与生命周期红线)

> **Trigger**: 当开发涉及定时轮询 (`setInterval`)、长链接、或复杂的跨端状态机流转时主动挂载。

## 1. 定时器绝对控制 (Timer Dominance)
- **挂载与卸载成对**: 凡是声明了 `setInterval` 或 `setTimeout` 的组件，**绝对必须**在 `onUnmounted` (Vue 3) 钩子中执行 `clearInterval` / `clearTimeout`。严防内存泄漏与幽灵请求。
- **状态终态阻断**: 在轮询的回调函数中，一旦检测到后端的终态（如 `READY_TO_IMPORT`, `COMPLETED`, `FAILED`），必须第一时间执行 `clearInterval`，终止后续请求。

## 2. 轮询容错与降级 (Polling Resilience)
- **单次异常不阻断**: 轮询请求遇到网络波动抛出异常时，应当通过 `try-catch` 捕获并在控制台记录警告，但**不应**直接抛出阻断整个轮询进程。
- **最大重试防爆**: 应当设置一个合理的兜底超时机制（例如轮询超过 10 分钟或累计失败 50 次），若达阈值，应自动终止定时器并向用户抛出明确的错误提示框。

## 3. 状态机驱动 UI (State-Machine Driven UI)
- **Handoff 契约优先**: 轮询中的状态判断逻辑（如 `if (status === 'PARSING')`），必须严格以 `.handoff_state.md` 中约定的状态枚举为准，严禁凭空捏造状态字符串。
- **防止双击穿透**: 在开启轮询进入全局 Loading 态时，必须禁用相关的操作按钮，防止用户重复触发任务。