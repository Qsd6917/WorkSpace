# TerminalPet 安装部署指南

本文档详细介绍如何在不同操作系统上安装和运行 TerminalPet 项目。

---

## 目录

- [环境要求](#环境要求)
- [安装步骤](#安装步骤)
- [运行方法](#运行方法)
- [常见问题解答](#常见问题解答)

---

## 环境要求

### Python 版本

- **最低要求**: Python 3.8
- **推荐版本**: Python 3.10 或更高版本

### 支持的操作系统

| 操作系统 | 支持状态 | 备注 |
|---------|---------|------|
| Windows | ✅ 完全支持 | Windows 10/11 |
| Linux | ✅ 完全支持 | 主流发行版（Ubuntu、Debian、Fedora、Arch 等） |
| macOS | ✅ 完全支持 | macOS 10.15+ |

### 项目依赖

项目依赖以下 Python 库：

| 依赖包 | 用途 |
|-------|------|
| textual | 终端用户界面框架 |
| rich | 终端富文本渲染 |
| psutil | 系统进程监控 |
| Pillow | 图像处理 |

---

## 安装步骤

### 1. 克隆项目（如适用）

```bash
git clone <repository-url>
cd TerminalPet
```

### 2. 创建虚拟环境（推荐）

使用虚拟环境可以隔离项目依赖，避免与系统 Python 环境冲突。

#### Windows

```powershell
# 创建虚拟环境
python -m venv venv

# 激活虚拟环境
.\venv\Scripts\Activate.ps1
```

如果遇到执行策略限制，请先运行：

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

#### Linux / macOS

```bash
# 创建虚拟环境
python3 -m venv venv

# 激活虚拟环境
source venv/bin/activate
```

### 3. 安装依赖

激活虚拟环境后，使用 pip 安装项目依赖：

```bash
pip install -r requirements.txt
```

或者手动安装各个依赖：

```bash
pip install textual rich psutil Pillow
```

### 4. 验证安装

运行以下命令验证依赖是否安装成功：

```bash
python -c "import textual; import rich; import psutil; import PIL; print('所有依赖安装成功！')"
```

---

## 运行方法

### 基本运行

在项目根目录下执行：

```bash
python main.py
```

### Windows 快捷运行

Windows 用户可以使用提供的 PowerShell 脚本：

```powershell
.\run.ps1
```

### 从虚拟环境运行

如果使用虚拟环境，请确保先激活环境：

#### Windows

```powershell
.\venv\Scripts\Activate.ps1
python main.py
```

#### Linux / macOS

```bash
source venv/bin/activate
python main.py
```

---

## 常见问题解答

### Q1: 如何创建和激活虚拟环境？

**Windows:**

```powershell
python -m venv venv
.\venv\Scripts\Activate.ps1
```

**Linux / macOS:**

```bash
python3 -m venv venv
source venv/bin/activate
```

### Q2: pip install 失败怎么办？

**问题**: 安装依赖时出现网络错误或超时

**解决方案**:

1. 使用国内镜像源：

```bash
pip install -r requirements.txt -i https://pypi.tuna.tsinghua.edu.cn/simple
```

2. 或者配置永久镜像源：

```bash
pip config set global.index-url https://pypi.tuna.tsinghua.edu.cn/simple
```

**问题**: 权限不足

**解决方案**:

```bash
pip install -r requirements.txt --user
```

### Q3: 提示 "python 不是内部或外部命令"

**原因**: Python 未添加到系统环境变量

**解决方案**:

1. 重新安装 Python，勾选 "Add Python to PATH" 选项
2. 或手动将 Python 安装路径添加到系统环境变量

### Q4: Windows 上运行 PowerShell 脚本提示执行策略错误

**错误信息**: `无法加载文件，因为在此系统上禁止运行脚本`

**解决方案**:

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### Q5: Pillow 安装失败

**问题**: Pillow 依赖系统级图像库

**Linux 解决方案**:

```bash
# Ubuntu/Debian
sudo apt-get install libjpeg-dev zlib1g-dev

# Fedora
sudo dnf install libjpeg-devel zlib-devel

# Arch Linux
sudo pacman -S jpeg zlib
```

**macOS 解决方案**:

```bash
brew install libjpeg zlib
```

### Q6: 运行时终端显示乱码

**解决方案**:

1. 确保终端支持 UTF-8 编码
2. Windows 用户建议使用 Windows Terminal 或 PowerShell 7+
3. 检查终端字体是否支持 Unicode 字符

### Q7: 如何退出程序？

在程序运行界面中按 `Ctrl+C` 或 `q` 键退出。

### Q8: 如何更新依赖？

```bash
pip install --upgrade -r requirements.txt
```

---

## 技术支持

如遇到其他问题，请查看项目 README.md 或提交 Issue。
