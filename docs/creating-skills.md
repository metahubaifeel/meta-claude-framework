# 创建 Skill 指南

本指南教你如何创建和贡献新的 skill。

## 什么是 Skill？

Skill 是 Claude Code 的参考知识库，包含：
- 最佳实践
- 代码模式
- 故障排除指南
- 实用示例

## 创建步骤

### 1. 使用脚本创建

```bash
./scripts/new-skill.sh my-skill-name
```

这会创建 `skills/my-skill-name/SKILL.md`。

### 2. 编辑内容

打开 `SKILL.md`，填写：

```markdown
---
name: my-skill-name
version: 1.0.0
description: 简短描述
category: domain-specific
tags: [tag1, tag2]
---

# Skill 标题

## 概述

这个 skill 解决什么问题。

## 何时使用

- 场景 1
- 场景 2

## 核心概念

### 概念 1

解释和示例代码。

```language
// 代码示例
```

## 模式与最佳实践

### 模式 1

**问题**: ...
**解决方案**: ...
**示例**: ...

## 反模式

应该避免什么。

## 故障排除

常见问题及解决方案。
```

### 3. 验证

```bash
./scripts/validate-skill.sh my-skill-name
```

### 4. 测试

在 Claude Code 中测试：
```bash
# 让 Claude 使用你的 skill
"使用 my-skill-name skill，帮我解决..."
```

### 5. 提交

```bash
git add skills/my-skill-name/
git commit -m "feat(skills): add my-skill-name"
git push origin feature/my-skill
```

## 最佳实践

### 内容质量

- 提供具体的、可运行的代码示例
- 解释 "为什么" 而不仅是 "怎么做"
- 包含常见陷阱和解决方案

### 结构清晰

- 使用清晰的标题层次
- 重要内容放在前面
- 使用列表和表格组织信息

### 保持更新

- 定期更新过时的信息
- 跟进技术发展
- 响应用户反馈

## 示例

查看现有 skill 获取灵感：
- [golang-patterns](../skills/golang-patterns/SKILL.md)
- [e2e-testing](../skills/e2e-testing/SKILL.md)
- [api-design](../skills/api-design/SKILL.md)

## 提交审核

创建 Pull Request 前，确保：
- [ ] 通过验证脚本
- [ ] 包含足够的示例
- [ ] 有故障排除部分
- [ ] 没有敏感信息

## 常见问题

### Q: Skill 应该多长？

A: 没有硬性要求，但通常 500-2000 行比较合适。重点在于内容的实用性和完整性。

### Q: 可以包含图片吗？

A: 可以，放在 skill 目录下的 `assets/` 文件夹中，使用相对路径引用。

### Q: 如何更新已有的 skill？

A: 直接编辑 SKILL.md，更新版本号，提交 PR。
