# PowerShell 配置优化指南

## 背景
PowerShell 启动时间过长通常是由于配置文件中加载了多个外部工具和模块，导致启动时需要执行大量初始化操作。本指南提供几种不同策略来优化启动时间。

## 配置选项

### 1. 标准配置 (`Microsoft.PowerShell_profile.ps1`)
- 保持所有原有功能
- 包含 Oh-my-Posh、Zoxide、Lsd、PSReadLine 等
- 启动时立即初始化所有功能
- 适合不介意启动时间，追求完整功能的用户

### 2. 优化配置 (`Microsoft.PowerShell_profile_optimized.ps1`)
- 保持所有原有功能
- 优化初始化过程，使用更高效的方法
- 轻量化 Oh-my-Posh 主题加载
- 直接初始化，避免临时文件
- 适合希望在功能和性能间取得平衡的用户

### 3. 懒加载配置 (`Microsoft.PowerShell_profile_lazypower.ps1`) - 推荐
- 启动时只加载最基本功能
- 其他功能在首次使用时才加载
- 大幅减少启动时间
- 所有功能仍完全可用
- 适合追求快速启动的用户

## 性能对比预期
- 原始配置: ~1000ms+
- 优化配置: ~300-600ms (视主题复杂度而定)
- 懒加载配置: ~100-200ms (首次使用额外功能时会有短暂加载时间)

## 切换配置方法
```powershell
# 备份当前配置
Copy-Item "$env:USERPROFILE\Documents\PowerShell\Microsoft.PowerShell_profile.ps1" "$env:USERPROFILE\Documents\PowerShell\Microsoft.PowerShell_profile.ps1.backup"

# 使用懒加载配置
Copy-Item "$env:USERPROFILE\Documents\PowerShell\Microsoft.PowerShell_profile_lazypower.ps1" "$env:USERPROFILE\Documents\PowerShell\Microsoft.PowerShell_profile.ps1"
```

## 如何选择
- **追求极致启动速度**: 使用懒加载配置
- **想要平衡**: 使用优化配置
- **不介意启动时间**: 使用标准配置

## 性能分析工具
- `performance-analyze.ps1`: 分析各组件对启动时间的影响
- `performance-compare.ps1`: 比较不同配置的性能
- `Show-PerformanceStats`: 查看当前配置的性能统计

## 恢复说明
任何时候都可以从备份恢复原始配置，或切换到其他配置选项。