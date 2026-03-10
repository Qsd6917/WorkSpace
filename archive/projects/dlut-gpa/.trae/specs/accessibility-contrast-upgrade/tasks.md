# 任务列表

- [x] 任务 1: 基础设施搭建
  - [x] 子任务 1.1: 创建 `src/styles/theme.css`，定义方案 A (默认) 的 CSS 变量。
  - [x] 子任务 1.2: 配置 `tailwind.config.js` 以使用语义化名称（如 `bg-primary`, `text-main`）。
  - [x] 子任务 1.3: 在 `src/index.tsx` (或 `main.tsx`) 中引入全局样式文件。

- [x] 任务 2: 核心重构 (App & Layout)
  - [x] 子任务 2.1: 移除 `App.tsx` 中的内联 `<style>` 标签。
  - [x] 子任务 2.2: 重构 `App.tsx` 主布局以使用语义化 Token。
  - [x] 子任务 2.3: 重构 `Header`、`StatsCard` 和 `Layout` 组件。

- [x] 任务 3: UI 组件重构
  - [x] 子任务 3.1: 更新 `CourseList` 和 `CourseFilterBar` 的颜色。
  - [x] 子任务 3.2: 更新模态框 (`EditCourseModal` 等) 的颜色。
  - [x] 子任务 3.3: 更新图表 (`ScoreDistributionChart`) 配色，适配 CSS 变量或提供回退方案。

- [x] 任务 4: 可访问性工具与验证
  - [x] 子任务 4.1: 创建 `src/utils/contrastChecker.ts` 用于计算对比度。
  - [x] 子任务 4.2: 创建临时的 `DesignSystem.tsx` 页面以展示配色并验证对比度。
  - [x] 子任务 4.3: 生成最终配色的对比度测试报告（Markdown 格式）。
