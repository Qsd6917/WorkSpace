# 工作区结构说明

这个仓库存放当前开发内容、写作项目、可复用脚本，以及历史归档项目。

## 当前布局

```text
workspace/
├── .claude/                  # Claude/Codex 本地配置
├── archive/                  # 已归档的项目、工具、记忆文件和个人内容
├── config/                   # 工作区与工具配置
├── docs/                     # 文档与组织报告
├── inbox/                    # 未分类文件的临时落点
├── novels/                   # 写作项目与草稿
├── scripts/                  # 工具脚本与辅助程序
├── self-improving-agent/     # 当前活跃的自我改进代理项目
├── DIRECTORY_STRUCTURE.md    # 详细目录结构说明
├── START_HERE.md             # 快速开始入口
└── README.md                 # 工作区概览
```

## 当前活跃区域

- **self-improving-agent**：代理核心实现、hooks 和相关文档。
- **novels**：持续写作中的内容，包括多章节草稿。
- **scripts**：按 automation、maintenance、dangerous 分类的工具脚本。
- **docs**：工作区级文档和操作说明。
- **inbox**：尚未归类文件的临时存放区。

## 归档区

`archive/` 用于存放不再活跃开发、但仍需保留参考价值的内容：

- `archive/projects/`：旧项目或暂停项目
- `archive/tools/`：归档工具
- `archive/personal/`：个人实验
- `archive/memories/`：与代理工作流相关的记忆产物

## 维护说明

- 活跃工作请放在根目录下的活跃分区中。
- 未确定归属的文件先放入 `inbox/`，再决定最终位置。
- 不再活跃的内容应移动到 `archive/`。
- 主要目录或关键文件发生变化时，请同步更新 `DIRECTORY_STRUCTURE.md`。
