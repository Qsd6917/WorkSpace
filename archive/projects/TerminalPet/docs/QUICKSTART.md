# TerminalPet 快速上手指南

## 5 分钟快速启动

### 步骤 1: 检查 Python 环境

```bash
python --version  # 需要 Python 3.8+
```

### 步骤 2: 安装依赖

```bash
pip install textual rich psutil
```

或者使用 requirements.txt：

```bash
pip install -r requirements.txt
```

### 步骤 3: 运行程序

```bash
python main.py
```

## 基础互动

程序启动后，你会看到一个终端窗口，中间显示宠物形象。

### 键盘快捷键

- **F** - 喂食（饱食度 +20）
- **P** - 玩耍（心情 +20，精力 -10）
- **S** - 睡觉（精力回满）
- **C** - 聊天（随机对话）
- **Q** - 退出

### 鼠标交互

- **点击宠物图片** - 摸头（心情 +5，亲密度 +2）
- **点击按钮** - 执行对应操作

## 隐藏彩蛋

输入 **科乐美秘技** 触发上帝模式：

```
↑ ↑ ↓ ↓ ← → ← → B A
```

（在程序窗口中按方向键和 B、A 键）

效果：所有状态值瞬间回满到 100。

## 常见问题

### Q: 图片显示不正常？
A: 确保终端支持 Unicode 和真彩色。Windows 用户建议使用 Windows Terminal。

### Q: 宠物状态不保存？
A: 程序正常退出时会自动保存。存档文件为 `pet_state.json`。

### Q: 如何更换宠物图片？
A: 替换 `assets/skins/default/` 目录下的 PNG 文件。

## 下一步

- 阅读 [PROJECT_OVERVIEW.md](PROJECT_OVERVIEW.md) 了解项目设计理念
- 查看 [FEATURES.md](FEATURES.md) 了解完整功能列表
- 阅读 [ARCHITECTURE.md](ARCHITECTURE.md) 了解代码结构
