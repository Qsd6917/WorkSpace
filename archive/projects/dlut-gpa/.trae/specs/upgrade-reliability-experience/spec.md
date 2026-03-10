# 可靠性与体验升级 Spec (Reliability & Experience Upgrade)

## Why (背景与目标)
目前 `dlut-gpa` 项目已经完成了架构重构，代码结构清晰。
然而，作为一个计算工具，**准确性**至关重要，目前缺乏自动化测试来保障 GPA 计算逻辑的正确性。
此外，作为学生工具，**移动端体验**和**离线访问**能力（PWA）将极大提升实用性。

## What Changes (变更内容)

### 1. 自动化测试体系 (Automated Testing)
- **引入 Vitest**: 配置轻量级单元测试框架。
- **GPA 逻辑测试**: 为 `gpaService.ts` 编写全面的单元测试，覆盖所有算法（DLUT 5.0, WES, 北大 4.0 等）的边界情况。
- **组件测试**: 为 `StatsCard` 和 `CourseList` 编写基础渲染测试。

### 2. PWA 渐进式 Web 应用 (Progressive Web App)
- **引入 `vite-plugin-pwa`**: 配置 Service Worker。
- **离线能力**: 缓存关键资源，支持离线查看成绩。
- **安装支持**: 添加 `manifest.json`，允许用户将应用添加到手机主屏幕。

### 3. 体验优化 (UX Polish)
- **暗黑模式 (Dark Mode)**: 实现独立于沙盒模式的暗黑主题切换。
- **动画增强**: 为列表操作添加平滑过渡动画（Framer Motion 或 Tailwind 原生）。

## Impact (影响范围)
- **新增文件**: `vitest.config.ts`, `src/services/gpaService.test.ts`, `manifest.webmanifest`
- **修改文件**: `vite.config.ts`, `package.json`, `src/App.tsx`

## ADDED Requirements (新增需求)
### Requirement: 计算准确性
核心 GPA 计算函数必须通过所有预设的测试用例（包含 0 分、60 分边界、满分等情况）。

### Requirement: 可安装性
在移动端浏览器访问时，应提示或允许用户“添加到主屏幕”，且离线状态下可打开应用。
