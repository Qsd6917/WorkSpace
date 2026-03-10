# 全面代码库优化 Spec

## Why (背景与目标)
当前 `dlut-gpa` 项目存在核心组件过大、类型定义宽松 (`any`)、国际化不彻底以及逻辑耦合严重等问题。
为了提高代码的可维护性、可扩展性和健壮性，我们需要进行一次全面的重构和优化。

## What Changes (变更内容)

### 1. 目录结构梳理 (Directory Restructuring)
- **迁移至 `src/`**: 将所有源码文件（components, services, contexts, App.tsx 等）移动到 `src/` 目录下，符合标准 Vite 项目结构。
- **细化目录**:
  - `src/components/common`: 通用 UI 组件（如 Modal, Button, Card）。
  - `src/components/features`: 业务功能组件（如 CourseList, GPAStats）。
  - `src/hooks`: 自定义 Hooks。
  - `src/utils`: 工具函数和常量。
  - `src/types`: 类型定义文件。
  - `src/locales`: 国际化文件。

### 2. 架构重构 (Architecture Refactoring)
- **拆分 `App.tsx`**: 将其拆分为 `Layout` (布局), `CourseFilterBar` (筛选栏), `Dashboard` (仪表盘) 等子组件。
- **拆分 `DataManagementModal.tsx`**: 提取二维码扫描逻辑到 `components/QRScanner.tsx`，提取导入导出逻辑到 `hooks/useDataManagement.ts`。
- **逻辑抽离 (Hooks)**:
  - `useCourseData`: 管理课程数据的 CRUD、沙盒模式和持久化。
  - `useQRScanner`: 管理摄像头调用和二维码解析。

### 3. 类型安全增强 (Type Safety)
- **消除 `any`**: 全局搜索并移除 `any` 类型，替换为具体的接口定义。
- **定义核心接口**: 在 `types.ts` 中完善 `Course`, `CourseFilter`, `Language` 等接口。
- **运行时验证**: 引入 Zod 或手动校验逻辑，确保导入数据的类型安全。

### 4. 国际化 (i18n) & 常量管理
- **分离翻译文件**: 将 `LanguageContext.tsx` 中的字典拆分到 `locales/zh.ts` 和 `locales/en.ts`。
- **消除硬编码**: 替换 `App.tsx` 和组件中的所有硬编码中文字符串（如算法名称、提示语）。

### 5. 性能与样式 (Performance & UI)
- **样式统一**: 移除内联 `<style>` 标签，完全迁移到 Tailwind CSS。
- **渲染优化**: 对列表项和重计算组件使用 `React.memo` 和 `useMemo`。

## Impact (影响范围)
- **涉及文件**: `App.tsx`, `components/*.tsx`, `contexts/LanguageContext.tsx`, `types.ts`
- **风险**: 重构可能会引入回归 Bug，需重点测试“沙盒模式”、“数据导入导出”和“GPA计算”功能。

## ADDED Requirements (新增需求)
### Requirement: 模块化结构
系统应当具有清晰的目录结构，单一文件代码行数不应超过 400 行。

### Requirement: 严格类型
构建过程不应出现任何 TypeScript 类型错误，且代码中不应包含非必要的 `any` 类型断言。
