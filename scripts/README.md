# 脚本目录说明

该目录按风险等级和用途组织。

## 分类

- `automation/`：用于搭建、检查和汇报工作区状态的可重复脚本
- `maintenance/`：低风险的本地辅助脚本和小工具
- `dangerous/`：会删除文件或安排删除任务的破坏性脚本
- `tests/`：工作区工具的自动化校验

## 使用说明

- 运行 `dangerous/` 下的任何脚本前，都应先人工审查内容。
- 需要快速查看工作区现状时，优先使用 `python scripts/automation/workspace_tools.py today`。
- 提交结构性变更前，优先运行 `python scripts/automation/workspace_tools.py audit`。
