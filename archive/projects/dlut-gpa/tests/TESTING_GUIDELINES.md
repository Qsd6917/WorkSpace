# 测试配置和说明

## 测试结构

```
tests/
├── unit/                         # 单元测试
│   ├── components/               # 组件单元测试
│   ├── hooks/                    # 钩子单元测试
│   ├── services/                 # 服务单元测试
│   └── utils/                    # 工具函数测试
├── integration/                  # 集成测试
│   ├── components/               # 组件集成测试
│   └── features/                 # 功能集成测试
└── e2e/                         # 端到端测试
    ├── pages/                    # 页面级别测试
    └── workflows/                # 工作流程测试
```

## 测试命令

```bash
# 运行所有测试
npm test

# 运行单元测试
npm run test:unit

# 运行集成测试
npm run test:integration

# 运行端到端测试
npm run test:e2e

# 运行测试并生成覆盖率报告
npm run test:coverage
```

## 测试框架

- **单元测试**: Jest + React Testing Library
- **端到端测试**: Playwright 或 Cypress
- **测试断言**: Jest expect
- **模拟**: Jest Mock Functions

## 测试规范

### 单元测试
- 测试单个组件或函数的行为
- 保持测试独立和可重复
- 使用mock处理外部依赖
- 目标覆盖率: 80%+

### 集成测试
- 测试组件间的协作
- 验证功能模块的整体行为
- 包含API调用和状态管理测试

### E2E测试
- 模拟真实用户操作
- 验证端到端工作流程
- 覆盖主要用户场景

## 示例测试

```javascript
// 示例单元测试
import { render, screen, fireEvent } from '@testing-library/react';
import CourseList from '../components/course/CourseList';

describe('CourseList', () => {
  test('renders courses correctly', () => {
    const courses = [
      { id: '1', name: 'Math', credits: 3, score: 95 }
    ];

    render(<CourseList courses={courses} />);

    expect(screen.getByText('Math')).toBeInTheDocument();
    expect(screen.getByText('3')).toBeInTheDocument();
    expect(screen.getByText('95')).toBeInTheDocument();
  });
});
```