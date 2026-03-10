# Tasks

- [x] Task 1: Configuration Update (配置优化)
  - [x] SubTask 1.1: Update `tailwind.config.js`: Rename `text-main` to `main`, `text-muted` to `muted`. (重命名配置键)
  - [x] SubTask 1.2: Update `src/styles/theme.css`: Increase lightness of `--color-text-muted` in dark mode. (提升暗色对比度)

- [x] Task 2: Global Refactoring (全局替换)
  - [x] SubTask 2.1: Global search & replace `text-text-main` -> `text-main`. (修复类名)
  - [x] SubTask 2.2: Global search & replace `text-text-muted` -> `text-muted`. (修复类名)
  - [x] SubTask 2.3: Scan specific components (`AddCourseForm`, `CourseList`) to remove any lingering `text-gray-*`. (清理残留灰色)

- [x] Task 3: Verification (验证)
  - [x] SubTask 3.1: Verify `AddCourseForm` inputs in dark mode. (验证输入框)
  - [x] SubTask 3.2: Verify `CourseList` text in dark mode. (验证列表文字)
