# DLUT-GPA 精简首页与 Excel/图片导出 Spec

## Why
当前首页包含“留学申请计算器”“AI 学业顾问”等模块，用户明确不需要且影响聚焦；同时数据管理只支持文本导入导出，缺少 Excel；分享报告缺少一键导出图片，降低可分享性与使用效率。

## What Changes
- 移除首页“留学申请计算器”入口模块（按钮卡片）。
- 移除首页“AI 学业顾问”模块。
- 数据管理模块支持导入/导出 Excel（.xlsx）文件。
- 分享报告支持一键导出图片（PNG），用于保存/转发。
- 顶部标题与描述文案精简：`h1` 与 `p` 统一简化为“DLUT-GPA”（及必要的简短说明）。

## Impact
- Affected specs: 首页内容精简、数据导入导出、分享报告能力、文案/I18N
- Affected code:
  - 首页布局与模块入口：[App.tsx](file:///d:/WorkSpace/dlut-gpa/src/App.tsx)
  - 顶部标题与描述：[Header.tsx](file:///d:/WorkSpace/dlut-gpa/src/components/layout/Header.tsx)、[LanguageContext.tsx](file:///d:/WorkSpace/dlut-gpa/src/contexts/LanguageContext.tsx)
  - 数据管理弹窗：[DataManagementModal.tsx](file:///d:/WorkSpace/dlut-gpa/src/components/DataManagementModal.tsx)
  - 分享报告弹窗：[ShareableReportModal.tsx](file:///d:/WorkSpace/dlut-gpa/src/components/ShareableReportModal.tsx)

## ADDED Requirements

### Requirement: Excel 导入导出
系统 SHALL 在数据管理模块提供 Excel 文件导入与导出能力。

#### Scenario: 导出 Excel
- **WHEN** 用户在数据管理弹窗点击“导出 Excel”
- **THEN** 浏览器下载 `.xlsx` 文件，包含课程数据（至少：课程名、学分、成绩、学期、属性、是否核心、是否计入）。

#### Scenario: 导入 Excel（成功）
- **WHEN** 用户选择一个 `.xlsx` 文件并导入
- **THEN** 系统解析并将课程数据写入当前数据集（遵循既有导入策略：覆盖或追加以现有交互为准），并提示成功/失败数量。

#### Scenario: 导入 Excel（失败）
- **WHEN** 文件缺少必要列或内容不可解析
- **THEN** 系统展示清晰的错误提示，不破坏现有数据。

### Requirement: 分享报告导出图片
系统 SHALL 在分享报告弹窗提供导出图片能力。

#### Scenario: 导出 PNG
- **WHEN** 用户在分享报告弹窗点击“导出图片”
- **THEN** 系统生成包含报告内容的 PNG 文件并下载。

## MODIFIED Requirements

### Requirement: 首页模块组成
系统 SHALL 不再在首页展示“留学申请计算器”入口模块与“AI 学业顾问”模块。

### Requirement: 标题文案精简
系统 SHALL 将顶部 `h1` 与描述 `p` 文案精简为“DLUT-GPA”（必要时保留一行简短副标题，但需保证信息密度与可读性）。

## REMOVED Requirements

### Requirement: 留学申请计算器入口模块
**Reason**：用户明确不需要该模块，影响首页聚焦。
**Migration**：仅移除入口与展示，不影响既有课程/GPA 计算逻辑。

### Requirement: 学业顾问模块
**Reason**：用户明确不需要该模块，且可能引入额外依赖与交互负担。
**Migration**：仅移除展示与触发入口，不影响其他功能。

