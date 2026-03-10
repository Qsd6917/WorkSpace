# Tasks

- [ ] Task 0: 目录结构迁移 (Directory Restructuring)
  - [ ] SubTask 0.1: 创建 `src` 目录，并建立 `components`, `hooks`, `services`, `utils`, `types`, `locales` 等子目录。
  - [ ] SubTask 0.2: 将现有代码文件移动到 `src` 目录下的对应位置（如 `types.ts` -> `src/types/index.ts`）。
  - [ ] SubTask 0.3: 更新 `index.html` 中的引用路径（指向 `/src/index.tsx`）。
  - [ ] SubTask 0.4: 更新 `tsconfig.json` 和 `vite.config.ts` 配置以适配新结构。
  - [ ] SubTask 0.5: 修复所有文件的导入路径。

- [ ] Task 1: 基础架构重构 (Architecture Refactoring)
  - [ ] SubTask 1.1: 创建 `components/Layout.tsx` 和 `components/Header.tsx`，从 `App.tsx` 中移出布局代码。
  - [ ] SubTask 1.2: 创建 `components/CourseFilterBar.tsx`，移出筛选逻辑和 UI。
  - [ ] SubTask 1.3: 创建 `hooks/useCourseData.ts`，移出 `App.tsx` 中的课程状态管理、沙盒模式和 LocalStorage 逻辑。
  - [ ] SubTask 1.4: 重构 `App.tsx`，使其只负责组装组件。

- [ ] Task 2: 复杂组件拆分 (Component Splitting)
  - [ ] SubTask 2.1: 从 `DataManagementModal.tsx` 中提取 `components/QRScanner.tsx`。
  - [ ] SubTask 2.2: 创建 `hooks/useDataImportExport.ts`，移出 CSV/JSON 解析和文件下载逻辑。
  - [ ] SubTask 2.3: 优化 `ShareableReportModal.tsx`，将 Canvas 绘制逻辑提取为工具函数。

- [ ] Task 3: 国际化与常量优化 (i18n & Constants)
  - [ ] SubTask 3.1: 创建 `locales/zh.ts` 和 `locales/en.ts`。
  - [ ] SubTask 3.2: 重构 `LanguageContext.tsx` 以加载外部翻译文件。
  - [ ] SubTask 3.3: 扫描并替换 `App.tsx` 中的硬编码字符串（如算法名、标签）。
  - [ ] SubTask 3.4: 扫描并替换 `components/` 下所有组件的硬编码字符串。

- [ ] Task 4: 类型安全与代码质量 (Type Safety & Quality)
  - [ ] SubTask 4.1: 在 `types.ts` 中完善 `ImportedCourse` 等缺失接口。
  - [ ] SubTask 4.2: 移除 `DataManagementModal.tsx` 中的 `any` 类型。
  - [ ] SubTask 4.3: 移除 `App.tsx` 中的 `as any` 断言。
  - [ ] SubTask 4.4: 移除所有内联 `<style>` 标签，替换为 Tailwind 类。
