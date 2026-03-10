# DLUT GPA 计算器

![DLUT Logo](https://upload.wikimedia.org/wikipedia/commons/thumb/8/88/Dalian_University_of_Technology_logo.png/96px-Dalian_University_of_Technology_logo.png)

> 专为大连理工大学学生设计的现代化GPA计算与分析工具

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![TypeScript](https://img.shields.io/badge/TypeScript-4.9-blue.svg)](https://www.typescriptlang.org/)
[![React](https://img.shields.io/badge/React-18.2-61DAFB.svg?logo=react)](https://reactjs.org/)
[![Vite](https://img.shields.io/badge/Vite-4.3-646CFF.svg?logo=vite)](https://vitejs.dev/)

## 📋 项目概述

DLUT GPA 计算器是一个现代化的Web应用，帮助大连理工大学学生高效管理、分析和优化学术表现。项目采用最新的前端技术栈，注重用户体验、可访问性和性能优化。

### ✨ 核心特性

- **精准GPA计算** - 支持多种计算方式和大连理工评分标准
- **课程管理** - 完整的课程CRUD功能
- **智能分析** - 数据可视化和AI学术建议
- **用户体验** - 响应式设计和流畅交互
- **无障碍访问** - 符合WCAG 2.1 AA标准
- **现代化技术栈** - React 18 + TypeScript + Vite

## 🚀 快速开始

### 环境要求

- Node.js v18+
- npm v8+

### 本地开发

```bash
# 克隆项目
git clone https://github.com/your-username/dlut-gpa.git
cd dlut-gpa

# 进入前端目录
cd frontend

# 安装依赖
npm install

# 启动开发服务器
npm run dev

# 构建生产版本
npm run build

# 预览生产构建
npm run preview

# 运行测试
npm run test
```

### 环境配置

复制 `.env.example` 到 `.env` 并根据需要修改配置：

```bash
# .env
VITE_API_BASE_URL=http://localhost:3000
VITE_APP_TITLE="DLUT GPA 计算器"
```

## 📁 项目结构

```
dlut-gpa/
├── frontend/                 # 前端代码
│   ├── src/
│   │   ├── components/       # UI组件
│   │   ├── pages/            # 页面组件
│   │   ├── hooks/            # 自定义React hooks
│   │   ├── services/         # API服务
│   │   ├── utils/            # 工具函数
│   │   ├── types/            # TypeScript类型
│   │   ├── assets/           # 静态资源
│   │   └── contexts/         # React上下文
│   ├── public/               # 静态资源
│   ├── tests/                # 测试文件
│   └── package.json
├── docs/                     # 文档
├── scripts/                  # 构建脚本
├── .github/                  # GitHub配置
└── README.md
```

## 🛠 技术栈

### 核心技术
- **Frontend Framework**: [React 18](https://reactjs.org/)
- **Language**: [TypeScript](https://www.typescriptlang.org/)
- **Build Tool**: [Vite](https://vitejs.dev/)
- **Styling**: [TailwindCSS](https://tailwindcss.com/)
- **Icons**: [Lucide React](https://lucide.dev/)
- **Charts**: [Recharts](https://recharts.org/)

### 开发工具
- **Code Formatting**: [Prettier](https://prettier.io/)
- **Linting**: [ESLint](https://eslint.org/)
- **Testing**: [Vitest](https://vitest.dev/) + [React Testing Library](https://testing-library.com/)
- **Type Checking**: [TypeScript](https://www.typescriptlang.org/)

### 性能优化
- **Code Splitting**: React.lazy + Suspense
- **Virtual Scrolling**: react-window
- **Debouncing**: Optimized search performance
- **Memoization**: React.memo, useMemo, useCallback

## 🔧 开发指南

### 添加新功能

1. **创建组件**
   ```typescript
   // src/components/NewFeature/NewFeature.tsx
   import React from 'react';

   interface NewFeatureProps {
     // Props interface
   }

   const NewFeature: React.FC<NewFeatureProps> = ({}) => {
     return (
       <div className="new-feature">
         {/* Component implementation */}
       </div>
     );
   };

   export default NewFeature;
   ```

2. **创建Hook**
   ```typescript
   // src/hooks/useNewFeature.ts
   import { useState, useEffect } from 'react';

   const useNewFeature = () => {
     const [data, setData] = useState<any>(null);

     useEffect(() => {
       // Implementation
     }, []);

     return { data };
   };

   export default useNewFeature;
   ```

### 代码规范

- 使用TypeScript编写类型安全的代码
- 组件遵循单一职责原则
- 使用React Hooks最佳实践
- 遵循无障碍访问标准

## 🧪 测试

```bash
# 运行所有测试
npm run test

# 运行单元测试
npm run test:unit

# 运行测试并生成覆盖率报告
npm run test:coverage

# 运行E2E测试
npm run test:e2e
```

测试覆盖率目标: 80%+

## 🚀 部署

### 生产构建
```bash
npm run build
```

构建产物位于 `frontend/dist/` 目录

### 部署选项
- 静态托管 (Netlify, Vercel, GitHub Pages)
- CDN部署
- 传统Web服务器

## 🤝 贡献

我们欢迎社区贡献！请查看 [CONTRIBUTING.md](./docs/CONTRIBUTING.md) 了解详细指南。

### 开发流程
1. Fork 仓库
2. 创建功能分支 (`git checkout -b feature/amazing-feature`)
3. 提交更改 (`git commit -m 'feat: add amazing feature'`)
4. 推送分支 (`git push origin feature/amazing-feature`)
5. 创建 Pull Request

## 📄 文档

- [项目架构](./docs/architecture/)
- [API文档](./docs/api/)
- [用户指南](./docs/guides/user.md)
- [开发者指南](./docs/guides/developer.md)

## 📄 许可证

MIT License - 查看 [LICENSE](./LICENSE) 文件了解详情

## 📞 支持

如有问题或建议，请：
- [提交Issue](https://github.com/your-username/dlut-gpa/issues)
- [发起讨论](https://github.com/your-username/dlut-gpa/discussions)
- 查看 [文档](./docs/)

---

<div align="center">

Built with ❤️ for DLUT Students | Made with React, TypeScript, and Vite

[回到顶部](#dlut-gpa-计算器)

</div>