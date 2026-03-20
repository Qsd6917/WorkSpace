# 仓库指南

## 项目结构与模块组织

这个仓库是一个工作区，而不是单一应用。活动内容应放在 `docs/`、`novels/`、`scripts/` 和 `self-improving-agent/`。暂时无法归类的文件先放入 `inbox/`，不再活跃的内容移动到 `archive/`。根目录应尽量保持精简，默认入口文件是 `README.md`、`START_HERE.md` 和 `DIRECTORY_STRUCTURE.md`。

`scripts/` 按用途分组：`automation/` 放可重复执行的工具，`maintenance/` 放低风险辅助脚本，`dangerous/` 放破坏性脚本，`tests/` 放自动化校验。新增活跃目录时，请同步添加 `INDEX.md` 或 `README.md`。

## 构建、测试与开发命令

工作区层面没有统一的构建命令，主要通过 Python 工具做检查：

```powershell
python scripts/automation/workspace_tools.py today
python scripts/automation/workspace_tools.py audit
python -m unittest scripts.tests.test_workspace_tools
git status --short
```

`today` 用于输出工作区快照，`audit` 用于检查根目录散落文件和缺失索引，`unittest` 用于验证工作区工具。涉及目录结构调整时，提交前先运行一次 `audit`。

## 代码风格与命名约定

各区域遵循现有风格。Python 使用 4 空格缩进，适度补充类型标注，函数和文件使用 `snake_case`，并尽量保持脚本轻依赖。PowerShell 脚本优先采用清晰的动词-名词式命名。Markdown 文档应使用简短段落，并明确写出路径，如 `scripts/automation/` 或 `archive/projects/`。

不要随意向根目录新增文件。除非原文件已经使用非 ASCII 内容，否则优先保持 ASCII。

## 测试指南

当前自动化测试主要集中在 `scripts/tests/test_workspace_tools.py`，使用 `unittest`。新增 Python 测试请采用 `test_<feature>.py` 命名，并尽量与被测代码放在相邻位置。工作区工具应同时覆盖正常输出和失败场景，例如缺失索引、目录结构异常等。

## 提交与 Pull Request 规范

当前历史中存在较短的祈使句提交信息，例如 `just commit`。更推荐使用更清晰的写法，如 `add workspace audit guide` 或 `reorganize scripts indexes`。提交标题应简洁、直接、以动作开头。

Pull Request 需要说明影响的工作区范围，概述文件移动或结构调整，并在有对应 issue 时附上关联。只有在修改渲染后的文档效果或归档项目中的 UI 时，才需要附截图。

## 安全与配置提示

运行 `scripts/dangerous/` 下的脚本前务必先审查内容。不要提交 `.claude/` 中的敏感信息或本机专属配置。只要目录结构发生变化，就应在同一次修改中更新 `DIRECTORY_STRUCTURE.md`。
