# Tasks
- [x] Task 1: 创建habitat.py模块，实现基本小屋渲染功能
  - [x] SubTask 1.1: 定义Habitat类和基本属性
  - [x] SubTask 1.2: 实现小屋主题系统
  - [x] SubTask 1.3: 实现装饰品管理系统
- [x] Task 2: 修改pet.py，集成小屋状态管理
  - [x] SubTask 2.1: 扩展Pet类以包含小屋配置
  - [x] SubTask 2.2: 修改save_state和load_state方法
  - [x] SubTask 2.3: 添加小屋相关方法
- [x] Task 3: 修改ui.py，集成小屋显示到UI
  - [x] SubTask 3.1: 创建HabitatDisplay组件
  - [x] SubTask 3.2: 修改主UI布局以包含小屋区域
  - [x] SubTask 3.3: 添加小屋控制按钮和快捷键
- [x] Task 4: 创建小屋资源文件夹和默认主题
  - [x] SubTask 4.1: 创建assets/habitats/default目录
  - [x] SubTask 4.2: 添加默认小屋图像资源
  - [x] SubTask 4.3: 添加几种预设小屋主题
- [x] Task 5: 测试和调试功能
  - [x] SubTask 5.1: 测试小屋显示功能
  - [x] SubTask 5.2: 测试主题切换功能
  - [x] SubTask 5.3: 测试状态保存和加载

# Task Dependencies
- [Task 2] depends on [Task 1]
- [Task 3] depends on [Task 1] and [Task 2]
- [Task 5] depends on [Task 1], [Task 2], [Task 3], and [Task 4]