# 自我改进代理

> “一种能够从每次交互中学习、积累模式与洞见，并持续提升自身能力的 AI 代理。” 基于 2025 年终身学习研究。

## 概述

这是一个**通用型自我改进系统**，学习来源覆盖所有技能使用经验，而不仅仅是 PRD。系统实现了完整的反馈闭环，包括：

- **多记忆架构**：语义记忆 + 情节记忆 + 工作记忆
- **自我纠错**：检测并修复技能指引错误
- **自我验证**：周期性验证技能准确性
- **Hooks 集成**：在技能事件上自动触发（before_start、after_complete、on_error）
- **进化标记**：带来源归因的可追踪变更

## 基于研究的设计

设计依据来自 2025 年相关研究：

| 研究 | 核心洞见 | 应用方式 |
|----------|-------------|-------------|
| [SimpleMem](https://arxiv.org/html/2601.02553v1) | 高效终身记忆 | 模式积累系统 |
| [Multi-Memory Survey](https://dl.acm.org/doi/10.1145/3748302) | 语义记忆 + 情节记忆 | 世界知识与经验结合 |
| [Lifelong Learning](https://arxiv.org/html/2501.07278v1) | 连续任务流学习 | 从每次技能使用中学习 |
| [Evo-Memory](https://shothota.medium.com/evo-memory-deepminds-new-benchmark) | 测试时终身学习 | 实时适应 |

## 自我改进闭环

```
┌─────────────────────────────────────────────────────────────────┐
│                         通用自我改进闭环                        │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│   技能事件 → 提取经验 → 抽象模式 → 更新                         │
│      │            │            │          │                      │
│      ▼            ▼            ▼          ▼                      │
│   ┌─────────────────────────────────────────────────────┐       │
│   │                   多记忆系统                          │       │
│   ├─────────────────────────────────────────────────────┤       │
│   │  语义记忆        │  情节记忆        │ 工作记忆         │       │
│   │  模式/规则       │  具体经历        │ 当前上下文       │       │
│   └─────────────────────────────────────────────────────┘       │
│                                                                 │
│   ┌─────────────────────────────────────────────────────┐       │
│   │                    反馈闭环                           │       │
│   │    用户反馈 → 置信度更新 → 模式适配                   │       │
│   └─────────────────────────────────────────────────────┘       │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

## 何时触发

### 自动触发（通过 hooks）

| 事件 | 触发条件 | 动作 |
|-------|---------|--------|
| **before_start** | 任意技能启动 | 记录会话开始 |
| **after_complete** | 任意技能完成 | 提取模式，更新技能 |
| **on_error** | Bash 非零退出 | 捕获错误上下文，触发自我纠错 |

### 手动触发

- 用户说“自我进化”“self-improve”“从经验中学习”
- 用户说“分析今天的经验”“总结教训”
- 用户要求改进某个具体技能

## 进化优先级矩阵

当出现可复用的新知识时，触发进化：

| 触发器 | 目标技能 | 优先级 | 动作 |
|---------|--------------|----------|--------|
| 发现新的 PRD 模式 | prd-planner | 高 | 加入质量检查表 |
| 架构取舍得到澄清 | architecting-solutions | 高 | 加入决策模式 |
| 学到 API 设计规则 | api-designer | 高 | 更新模板 |
| 发现调试修复模式 | debugger | 高 | 加入反模式清单 |
| 评审检查项有缺口 | code-reviewer | 高 | 补充检查项 |
| 得到性能/安全洞见 | performance-engineer, security-auditor | 高 | 加入模式库 |
| 发现 UI/UX 规格问题 | prd-planner, architecting-solutions | 高 | 补充视觉规格要求 |
| 发现 React/状态模式 | debugger, refactoring-specialist | 中 | 加入模式库 |
| 测试策略得到改进 | test-automator, qa-expert | 中 | 更新方法 |
| CI/部署修复出现 | deployment-engineer | 中 | 加入排障说明 |

## 多记忆架构

### 1. 语义记忆（`memory/semantic-patterns.json`）

用于存储可跨上下文复用的**抽象模式与规则**：

```json
{
  "patterns": {
    "pattern_id": {
      "id": "pat-2025-01-11-001",
      "name": "Pattern Name",
      "source": "user_feedback|implementation_review|retrospective",
      "confidence": 0.95,
      "applications": 5,
      "created": "2025-01-11",
      "category": "prd_structure|react_patterns|async_patterns|...",
      "pattern": "One-line summary",
      "problem": "What problem does this solve?",
      "solution": { ... },
      "quality_rules": [ ... ],
      "target_skills": [ ... ]
    }
  }
}
```

### 2. 情节记忆（`memory/episodic/`）

用于存储**具体经历及其经过**：

```
memory/episodic/
├── 2025/
│   ├── 2025-01-11-prd-creation.json
│   ├── 2025-01-11-debug-session.json
│   └── 2025-01-12-refactoring.json
```

### 3. 工作记忆（`memory/working/`）

用于存储**当前会话上下文**：

```
memory/working/
├── current_session.json   # 当前会话数据
├── last_error.json        # 用于自我纠错的错误上下文
└── session_end.json       # 会话结束标记
```

## 自我改进流程

### 阶段 1：提取经验

每次技能执行完成后，提取以下信息：

```yaml
What happened:
  skill_used: {which skill}
  task: {what was being done}
  outcome: {success|partial|failure}

Key Insights:
  what_went_well: [what worked]
  what_went_wrong: [what didn't work]
  root_cause: {underlying issue if applicable}

User Feedback:
  rating: {1-10 if provided}
  comments: {specific feedback}
```

### 阶段 2：抽象模式

将经验转化为可复用模式：

| 具体经验 | 抽象模式 | 目标技能 |
|--------------------|------------------|--------------|
| “用户忘记保存 PRD 笔记” | “始终把思考落到文件中” | prd-planner |
| “代码评审漏掉 SQL 注入” | “补充安全检查项” | code-reviewer |
| “回调是空的，功能失效” | “验证回调是否真正实现” | debugger |
| “Net APY 位置含糊” | “UI 规格需明确相对位置” | prd-planner |

### 阶段 3：更新技能

将对应技能文件加上**进化标记**并更新内容：

```markdown
<!-- Evolution: 2025-01-12 | source: ep-2025-01-12-001 | skill: debugger -->

## 新增模式（2025-01-12）

**Pattern**: Always verify callbacks are not empty functions

**Source**: Episode ep-2025-01-12-001

**Confidence**: 0.95
```

### 阶段 4：整合记忆

1. 更新语义记忆 `memory/semantic-patterns.json`
2. 存储情节记忆 `memory/episodic/YYYY-MM-DD-{skill}.json`
3. 根据应用情况和反馈更新模式置信度
4. 清理过时模式

## 自我纠错（on_error hook）

触发条件：

- Bash 命令返回非零退出码
- 按技能指引执行后测试失败
- 用户反馈指引产生了错误结果

## Hooks 集成

### 在 Claude Code 设置中接入 hooks

将以下内容添加到 `~/.claude/settings.json`：

```json
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Bash|Write|Edit",
        "hooks": [
          {
            "type": "command",
            "command": "bash ${SKILLS_DIR}/self-improving-agent/hooks/pre-tool.sh \"$TOOL_NAME\" \"$TOOL_INPUT\""
          }
        ]
      }
    ],
    "PostToolUse": [
      {
        "matcher": "Bash",
        "hooks": [
          {
            "type": "command",
            "command": "bash ${SKILLS_DIR}/self-improving-agent/hooks/post-bash.sh \"$TOOL_OUTPUT\" \"$EXIT_CODE\""
          }
        ]
      }
    ],
    "Stop": [
      {
        "matcher": "",
        "hooks": [
          {
            "type": "command",
            "command": "bash ${SKILLS_DIR}/self-improving-agent/hooks/session-end.sh"
          }
        ]
      }
    ]
  }
}
```

## 最佳实践

### 应当做

- 从每一次技能交互中学习
- 在合适的抽象层级提取模式
- 同步更新多个相关技能
- 跟踪置信度和应用次数
- 使用进化/纠错标记保持可追踪性
- 在广泛应用前先验证指引

### 不要做

- 从单次经历过度泛化
- 不跟踪置信度就更新技能
- 忽略负面反馈
- 做出会破坏现有功能的修改
- 生成互相冲突的模式
- 在不了解上下文的情况下更新技能

## 快速开始

每次技能执行完成后，该代理会自动：

1. 分析发生了什么
2. 提取模式和洞见
3. 更新相关技能文件
4. 记录到记忆系统中供后续复用
5. 汇报摘要给用户

## 参考资料

- [SimpleMem: Efficient Lifelong Memory for LLM Agents](https://arxiv.org/html/2601.02553v1)
- [A Survey on the Memory Mechanism of Large Language Model Agents](https://dl.acm.org/doi/10.1145/3748302)
- [Lifelong Learning of LLM based Agents](https://arxiv.org/html/2501.07278v1)
- [Evo-Memory: DeepMind's Benchmark](https://shothota.medium.com/evo-memory-deepminds-new-benchmark)
- [Let's Build a Self-Improving AI Agent](https://medium.com/@nomannayeem/lets-build-a-self-improving-ai-agent-that-learns-from-your-feedback-722d2ce9c2d9)
