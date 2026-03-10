# TerminalWelcome

一个 PowerShell 终端欢迎界面模块，在每次打开终端时显示个性化的欢迎信息。

## 功能特性

- **个性化问候**: 显示用户名和自定义欢迎语
- **日期时间**: 公历/农历日期、节日信息
- **天气信息**: 实时天气和温度（可选）
- **系统信息**: CPU、内存、磁盘使用率
- **快捷方式**: 快速访问常用目录
- **每日一言**: 随机名言/语录
- **主题系统**: 多种配色主题可切换
- **打字机效果**: 优雅的逐字显示动画

## 快速开始

### 1. 安装

克隆或下载本项目到本地，例如：

```powershell
cd D:\WorkSpace
# 项目已在 D:\WorkSpace\TerminalWelcome
```

### 2. 导入模块

```powershell
Import-Module .\TerminalWelcome.psd1
```

### 3. 运行

```powershell
Show-TerminalWelcome
# 或使用别名
welcome
```

### 4. 首次使用

首次运行时会自动启动设置向导，引导你配置：
- 用户名
- 城市（用于天气）
- 主题选择

## 配置说明

配置文件位于 `~/.TerminalWelcome/config.json`

### 配置项

| 字段 | 说明 |
|-----|------|
| `username` | 显示的用户名 |
| `theme` | 主题名称 |
| `modules` | 启用的模块列表 |
| `weather.city` | 天气城市 |
| `shortcuts` | 快捷目录列表 |

### 示例配置

```json
{
  "username": "YourName",
  "theme": "Ocean",
  "modules": ["greeting", "today", "system", "shortcuts"],
  "weather": { "city": "Beijing" },
  "shortcuts": [
    { "name": "Work", "path": "D:\\Work" }
  ]
}
```

## 可用主题

| 主题 | 说明 |
|-----|------|
| Default | 默认主题 |
| Ocean | 海洋蓝 |
| Forest | 森林绿 |
| Sunset | 日落橙 |
| Dark | 深色模式 |

## 模块说明

| 模块 | 功能 |
|-----|------|
| `greeting` | 个性化问候 |
| `today` | 日期、天气 |
| `system` | 系统资源信息 |
| `shortcuts` | 快捷方式列表 |

## 自动启动

在 PowerShell 配置文件中添加：

```powershell
Import-Module D:\WorkSpace\TerminalWelcome\TerminalWelcome.psd1
Show-TerminalWelcome
```

编辑配置文件：

```powershell
notepad $PROFILE
```

## 项目结构

```
TerminalWelcome/
├── TerminalWelcome.psd1    # 模块清单
├── TerminalWelcome.psm1    # 模块主文件
├── install.ps1             # 安装脚本
├── uninstall.ps1           # 卸载脚本
├── config/
│   └── default.json        # 默认配置
├── data/
│   ├── themes.json         # 主题定义
│   └── quotes.json         # 名言库
├── modules/
│   ├── greeting.ps1        # 问候模块
│   ├── today.ps1           # 日期天气模块
│   ├── system.ps1          # 系统信息模块
│   └── shortcuts.ps1       # 快捷方式模块
├── services/
│   ├── theme.ps1           # 主题服务
│   ├── weather.ps1         # 天气服务
│   ├── lunar.ps1           # 农历服务
│   └── quotes.ps1          # 名言服务
└── utils/
    ├── config.ps1          # 配置管理
    ├── render.ps1          # 渲染工具
    └── typewriter.ps1      # 打字机效果
```

## 自定义

### 添加新模块

在 `modules/` 目录创建 `.ps1` 文件，定义 `Show-模块名` 函数：

```powershell
function Show-CustomModule {
    Write-Host "Custom Content" -ForegroundColor Cyan
}
```

然后在配置文件的 `modules` 数组中添加模块名。

### 添加新主题

编辑 `data/themes.json`，添加主题配色方案。

## 依赖

- PowerShell 5.1+ / PowerShell Core
- 网络连接（用于天气和农历 API）

## License

MIT
