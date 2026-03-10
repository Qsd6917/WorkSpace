# TerminalWelcome 快速上手指南

## 3 分钟快速启动

### 步骤 1: 导入模块

```powershell
cd D:\WorkSpace\TerminalWelcome
Import-Module .\TerminalWelcome.psd1
```

### 步骤 2: 运行

```powershell
Show-TerminalWelcome
# 或
welcome
```

### 步骤 3: 完成设置向导

按提示输入：
1. 你的名字
2. 所在城市（天气用）
3. 选择喜欢的主题

## 常用命令

```powershell
# 显示欢迎界面
Show-TerminalWelcome

# 重新运行设置向导
# (删除配置文件后再次运行即可)
Remove-Item ~/.TerminalWelcome/config.json
welcome

# 查看已加载的模块
Get-Module TerminalWelcome
```

## 配置自动启动

### 方法 1: 编辑 PowerShell 配置文件

```powershell
# 打开配置文件
notepad $PROFILE

# 添加以下内容：
Import-Module D:\WorkSpace\TerminalWelcome\TerminalWelcome.psd1
Show-TerminalWelcome
```

### 方法 2: 使用安装脚本

```powershell
.\install.ps1
```

## 修改配置

配置文件位置：`~/.TerminalWelcome/config.json`

### 快速修改示例

```powershell
# 用记事本打开
notepad ~/.TerminalWelcome/config.json

# 或用 VS Code
code ~/.TerminalWelcome/config.json
```

## 常见问题

### Q: 导入模块时报错？
A: 可能需要绕过执行策略：
```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
```

### Q: 天气显示不正常？
A: 检查网络连接，或暂时从 modules 中移除 `today` 模块。

### Q: 如何禁用某个模块？
A: 编辑配置文件，从 `modules` 数组中删除对应模块名。

### Q: 如何更换主题？
A: 修改配置文件的 `theme` 字段，或删除配置文件重新运行向导。

## 下一步

- 阅读 `data/themes.json` 了解所有可用主题
- 在 `modules/` 目录查看各模块源码
- 创建自己的模块添加到 `modules/` 目录
