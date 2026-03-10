# Fix Dark Mode Visibility Spec

## Why
用户反馈暗色模式下部分字体依然看不清，且之前的重构引入了冗余的类名（如 `text-text-main`），导致代码可读性差且容易出错。同时，`muted` 颜色的对比度在暗色模式下不足（尤其是作为 placeholder 时）。

## What Changes

### 1. 优化 Tailwind 配置命名
简化 `tailwind.config.js` 中的颜色键名，使其生成的类名更加自然：
- `text-main` -> `main` (生成类名: `text-main`, `bg-main`)
- `text-muted` -> `muted` (生成类名: `text-muted`, `bg-muted`)

### 2. 提升暗色模式对比度
调整 `src/styles/theme.css` 中的暗色模式变量：
- `--color-text-muted`: 亮度从 `65%` 提升至 `75%`，色相微调以增加在深蓝背景上的可见度。
- `--color-surface`: 稍微提亮，增加与背景的层次感。

### 3. 全局类名替换与清理
- 将所有 `text-text-main` 替换为 `text-main`。
- 将所有 `text-text-muted` 替换为 `text-muted`。
- 扫描并移除剩余的 `text-gray-XXX` 类名，强制使用语义化颜色。

## Impact
- **Affected Specs**: `accessibility-contrast-upgrade` (修正其遗留问题)
- **Affected Code**: 
    - `tailwind.config.js`
    - `src/styles/theme.css`
    - `src/**/*.tsx` (全局替换)

## ADDED Requirements
### Requirement: High Contrast Text
- **Scenario: Input Placeholder**
    - **WHEN** 在暗色模式下显示输入框占位符
    - **THEN** 占位符颜色必须清晰可见（对比度至少 3:1）。

## MODIFIED Requirements
### Requirement: Semantic Class Names
- 系统不再使用 `text-text-main` 这种双重前缀的类名，统一使用标准 Tailwind 风格（如 `text-main`）。
