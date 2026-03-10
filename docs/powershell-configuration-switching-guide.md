# PowerShell 配置切换和测试指南

## 当前状况
您当前的 PowerShell 启动时间约为 1434ms，远高于正常的 <200ms 目标。这表明可能存在深层次的性能问题。

## 诊断步骤

### 1. 运行诊断脚本
首先运行诊断脚本以了解系统状况：
```powershell
.\diagnose-startup-issues.ps1
```

### 2. 检查当前配置文件
查看当前配置文件内容，检查是否有不必要的初始化：
```powershell
Get-Content $PROFILE.CurrentUserAllHosts
```

## 测试方案

### 方案A: 完全禁用配置测试
这是为了测试 PowerShell 原生启动速度：
```powershell
# 在命令行启动时不加载配置
pwsh -noprofile
```

### 方案B: 使用快速配置测试
临时替换配置以测试效果：
```powershell
# 备份当前配置
Copy-Item $PROFILE.CurrentUserAllHosts $PROFILE.CurrentUserAllHosts.bak -Force

# 使用快速配置
Copy-Item "$env:USERPROFILE\Documents\PowerShell\Microsoft.PowerShell_profile_fast.ps1" $PROFILE.CurrentUserAllHosts

# 重启 PowerShell 测试
```

### 方案C: 使用懒加载配置测试
```powershell
# 使用懒加载配置 (推荐方案)
Copy-Item "$env:USERPROFILE\Documents\PowerShell\Microsoft.PowerShell_profile_lazypower.ps1" $PROFILE.CurrentUserAllHosts
```

## 进一步排查

如果即使使用最简配置启动时间仍然很长，问题可能出现在：

1. **系统级问题**：
   - 检查杀毒软件是否扫描 PowerShell 进程
   - 检查磁盘 I/O 性能
   - 检查系统整体性能

2. **PowerShell 模块问题**：
   - 某些模块可能在后台自动加载
   - 检查 $PROFILE.AllUsersAllHosts 和 $PROFILE.AllUsersCurrentHost

3. **网络问题**：
   - 代理检测可能因网络超时造成延迟
   - DNS 解析问题

## 性能监控

在测试时使用以下命令来精确测量启动时间：
```powershell
Measure-Command { pwsh -noprofile -c "Write-Host 'Test'" }
```

## 回滚说明

如果任何测试出现问题，可以从备份恢复：
```powershell
Copy-Item $PROFILE.CurrentUserAllHosts.bak $PROFILE.CurrentUserAllHosts
```

## 推荐顺序
1. 先运行诊断脚本了解现状
2. 尝试使用快速配置测试
3. 如仍有问题，尝试禁用配置测试
4. 根据结果采取相应措施