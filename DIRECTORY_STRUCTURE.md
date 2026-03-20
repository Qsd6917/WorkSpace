# 工作区目录结构

## 概览
```text
/workspace
├── .claude/                            # 本地 Claude/Codex 配置
│   ├── pwsh-profile.ps1
│   └── settings.local.json
├── .git/                               # Git 元数据
├── archive/                            # 已归档资源
│   ├── memories/
│   ├── personal/
│   ├── projects/
│   │   ├── WeFlow/
│   │   ├── TerminalPet/
│   │   ├── TerminalWelcome/
│   │   ├── algorithmic-sanctuary/
│   │   ├── dlut-gpa/
│   │   └── 日记/
│   └── tools/
├── config/                             # 配置文件
├── docs/                               # 工作区文档
│   ├── AGENTS.md
│   ├── HEARTBEAT.md
│   ├── INDEX.md
│   ├── IDENTITY.md
│   ├── SOUL.md
│   ├── TOOLS.md
│   ├── USER.md
│   ├── powershell-configuration-options.md
│   ├── powershell-configuration-switching-guide.md
│   ├── powershell-optimization-notes.md
│   └── workspace_organization_report.md
├── inbox/                              # 临时未分类文件
│   └── README.md
├── novels/                             # 创意写作工作区
│   ├── INDEX.md
│   ├── novel_sample.md
│   ├── _template/
│   │   ├── INDEX.md
│   │   ├── characters.md
│   │   ├── outline.md
│   │   ├── chapters/
│   │   └── notes/
│   ├── digital-awakening/
│   └── quantum-echo/
├── scripts/                            # 工具脚本
│   ├── INDEX.md
│   ├── README.md
│   ├── automation/
│   │   ├── install-all-skills.ps1
│   │   └── workspace_tools.py
│   ├── dangerous/
│   │   ├── delete.bat
│   │   ├── delete_task.ps1
│   │   └── schedule_delete.ps1
│   ├── maintenance/
│   │   └── simple_utils.py
│   └── tests/
│       └── test_workspace_tools.py
├── self-improving-agent/               # 活跃 AI 系统
│   ├── INDEX.md
│   ├── README.md
│   ├── IMPLEMENTATION_SUMMARY.md
│   ├── test-setup.sh
│   └── hooks/
│       ├── pre-tool.sh
│       ├── post-bash.sh
│       └── session-end.sh
├── DIRECTORY_STRUCTURE.md
├── START_HERE.md
└── README.md
```

## 活跃组件

### self-improving-agent
自我改进 AI 工作流的核心实现，包括 hook 脚本与相关文档。

### docs
集中存放工作区使用说明、身份/上下文文件与操作笔记。

### novels
当前写作项目，按章节组织，并提供可复用的项目模板。

### scripts
按风险级别划分的工作区工具脚本，另含 `today` / `audit` 辅助工具。

## 归档结构

`archive/` 用于保存当前不再活跃、但仍需保留作参考的项目与资源。

## 维护要求

为保持结构清晰：
1. 活跃工作应保留在 `self-improving-agent/`、`docs/`、`novels/` 和 `scripts/`
2. 不再活跃的项目应移动到合适的 `archive/` 子目录
3. 主要目录或关键文件变动后，应同步更新本文件
