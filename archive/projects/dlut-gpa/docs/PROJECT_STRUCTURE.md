# DLUT GPA 计算器项目结构

## 概述

```
dlut-gpa/
├── docs/                           # 文档目录
│   ├── README.md                   # 项目文档
│   ├── CONTRIBUTING.md             # 贡献指南
│   └── CHANGELOG.md                # 变更日志
├── src/                            # 源代码目录
│   ├── app/                        # 主应用程序组件
│   ├── components/                 # UI组件
│   │   ├── analytics/              # 分析相关组件
│   │   ├── course/                 # 课程管理组件
│   │   ├── data/                   # 数据管理组件
│   │   ├── layout/                 # 布局组件
│   │   └── common/                 # 通用组件
│   ├── contexts/                   # React上下文
│   ├── hooks/                      # 自定义React钩子
│   ├── services/                   # 业务逻辑服务
│   ├── types/                      # TypeScript类型定义
│   ├── utils/                      # 工具函数
│   └── assets/                     # 静态资源
│       └── styles/                 # 样式文件
├── tests/                          # 测试文件
│   ├── unit/                       # 单元测试
│   ├── integration/                # 集成测试
│   └── e2e/                        # 端到端测试
├── scripts/                        # 脚本文件
│   └── build/                      # 构建脚本
├── public/                         # 公共资源
├── dist/                           # 构建输出目录
├── node_modules/                   # 依赖包
├── package.json                    # 项目配置
├── package-lock.json               # 锁定依赖版本
├── tsconfig.json                   # TypeScript配置
├── vite.config.ts                  # Vite构建配置
├── .gitignore                      # Git忽略规则
└── README.md                       # 项目说明
```

## 目录说明

### docs/
存放项目的所有文档，包括用户手册、API文档、贡献指南等。

### src/
项目的主要源代码目录。

### tests/
测试文件，按照测试类型分类。

### scripts/
构建和开发相关的脚本文件。

### public/
公共静态资源文件，如图标、manifest等。

### dist/
构建后的生产代码输出目录。

## 组件组织原则

组件按功能领域组织，每个功能领域下又分为子组件。主要组织方式：

- analytics/: 数据分析相关组件
- course/: 课程管理相关组件
- data/: 数据管理相关组件
- layout/: 布局相关组件
- common/: 通用组件

## 开发约定

- 所有组件使用 TypeScript 编写
- 使用 PascalCase 命名组件文件
- 相关功能的文件放在同一目录下
- 使用 index.ts 组织目录的导出