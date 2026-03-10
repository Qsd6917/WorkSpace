# 宠物小屋功能 Spec

## Why
目前TerminalPet只有宠物本身，缺少环境元素。添加一个可定制的宠物小屋功能，可以让用户个性化宠物的生活空间，增强互动性和沉浸感。

## What Changes
- 添加宠物小屋显示区域
- 实现小屋主题切换功能
- 添加小屋装饰物品系统
- 集成到现有UI布局中
- 保存小屋配置到状态文件

## Impact
- Affected specs: UI布局、状态管理
- Affected code: ui.py, pet.py, renderer.py
- 新增文件: habitat.py, assets/habitats/

## ADDED Requirements
### Requirement: 宠物小屋显示
系统应提供一个独立的小屋显示区域，展示宠物所处的环境。

#### Scenario: 成功显示小屋
- **WHEN** 用户启动TerminalPet
- **THEN** 在宠物旁边显示默认小屋环境

### Requirement: 小屋主题切换
系统应允许用户切换不同的小屋主题。

#### Scenario: 主题切换成功
- **WHEN** 用户按下'H'键或点击切换按钮
- **THEN** 小屋主题切换到下一个可用主题

### Requirement: 小屋装饰系统
系统应允许用户添加/移除小屋装饰品。

#### Scenario: 添加装饰品
- **WHEN** 用户选择装饰品并确认
- **THEN** 装饰品出现在小屋中

## MODIFIED Requirements
### Requirement: 状态保存
扩展pet_state.json以包含小屋配置信息，包括主题和装饰品位置。

## REMOVED Requirements
### Requirement: 无
**Reason**: 无功能被移除
**Migration**: 无