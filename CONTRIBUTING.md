# Contributing to Everything Claude Code

感谢你对 ECC 框架的兴趣！以下是贡献指南。

## 📋 目录

- [如何贡献](#如何贡献)
- [Skill 开发指南](#skill-开发指南)
- [Agent 开发指南](#agent-开发指南)
- [代码审查流程](#代码审查流程)
- [提交规范](#提交规范)

---

## 如何贡献

### 报告问题

如果你发现了 bug 或有功能建议：

1. 先搜索现有 issues，避免重复
2. 创建新 issue，使用对应的模板
3. 提供详细的复现步骤和环境信息

### 提交代码

1. Fork 本仓库
2. 创建 feature 分支 (`git checkout -b feature/amazing-feature`)
3. 提交你的修改 (`git commit -m 'feat: add amazing feature'`)
4. 推送到分支 (`git push origin feature/amazing-feature`)
5. 创建 Pull Request

---

## Skill 开发指南

### 创建新 Skill

```bash
# 使用脚本创建新 skill
./scripts/new-skill.sh my-skill-name

# 这将创建：
# skills/my-skill-name/
# └── SKILL.md
```

### Skill 结构

每个 skill 必须遵循以下结构：

```markdown
---
name: skill-name
version: 1.0.0
description: 简短描述
category: language-specific | framework-specific | domain-specific
tags: [tag1, tag2]
dependencies: [optional-skill]
---

# Skill 名称

## 概述

这个 skill 解决什么问题，适用于什么场景。

## 何时使用

- 场景 1
- 场景 2
- 场景 3

## 核心概念

### 概念 1

解释和示例代码。

### 概念 2

解释和示例代码。

## 模式与最佳实践

### 模式 1: 模式名称

**问题**: 解决什么问题？
**解决方案**: 如何实现？
**示例**:
```language
// 代码示例
```
**权衡**: 优缺点分析

## 反模式

### 反模式 1

应该避免什么，为什么？

## 故障排除

### 问题 1

**症状**: 你会看到什么？
**原因**: 为什么会发生？
**解决方案**: 如何解决？

## 参考资料

- 外部文档链接
- 相关 skill
- 进一步阅读

## 更新日志

- v1.0.0 (2026-03-01): 初始版本
```

### Skill 质量标准

提交 skill 前请检查：

#### 必须有
- [ ] 清晰的概述和用途
- [ ] 至少 3 个可运行的示例
- [ ] 常见陷阱文档化
- [ ] 故障排除部分
- [ ] 正确的元数据头

#### 应该有
- [ ] 性能考虑
- [ ] 安全影响
- [ ] 测试策略
- [ ] 迁移指南（如适用）

#### 可选
- [ ] 可视化图表
- [ ] 视频参考
- [ ] 社区示例
- [ ] 基准数据

### Skill 验证

```bash
# 验证 skill 格式
./scripts/validate-skill.sh my-skill

# 测试 skill 内容
./scripts/test-skill.sh my-skill
```

---

## Agent 开发指南

### Agent 结构

```markdown
---
name: agent-name
description: 简短描述
tools: ["Read", "Write", "Edit", "Bash"]
model: sonnet | opus | haiku
---

# Agent 名称

## 你的角色

描述这个 agent 的职责。

## 工作流程

### 1. 步骤一

详细说明。

### 2. 步骤二

详细说明。

## 输出格式

```
预期的输出格式
```

## 最佳实践

1. 建议 1
2. 建议 2
3. 建议 3

## 何时运行

**总是**: 在什么情况下总是运行
**立即**: 在什么情况下立即运行
```

---

## 代码审查流程

所有提交都需要通过以下检查：

### 自动化检查

- [ ] Skill 格式验证通过
- [ ] 没有敏感信息泄露
- [ ] 代码示例可运行
- [ ] 文档链接有效

### 人工审查

- [ ] 内容准确性
- [ ] 清晰度评估
- [ ] 实用性评估
- [ ] 与现有 skill 不重复

---

## 提交规范

使用 [Conventional Commits](https://www.conventionalcommits.org/) 规范：

### 格式

```
<type>(<scope>): <description>

<body>

<footer>
```

### 类型

| 类型 | 说明 |
|------|------|
| `feat` | 新功能 |
| `fix` | Bug 修复 |
| `docs` | 文档更新 |
| `style` | 格式调整（不影响代码功能）|
| `refactor` | 重构 |
| `test` | 测试相关 |
| `chore` | 构建/工具相关 |

### 示例

```
feat(skills): add kubernetes-deployment skill

- Add deployment patterns for Kubernetes
- Include pod scaling strategies
- Add troubleshooting section for common issues

docs(agents): update code-reviewer documentation

- Clarify review criteria
- Add more code examples
```

### Scope

- `skills/<name>` - 特定 skill
- `agents/<name>` - 特定 agent
- `rules/<name>` - 特定规则
- `core` - 核心框架

---

## 社区准则

### 行为准则

- 尊重所有贡献者
- 接受建设性批评
- 专注于最佳实践
- 欢迎新想法

### 讨论

- 使用 GitHub Discussions 进行一般讨论
- 使用 Issues 报告 bug 或请求功能
- 使用 Pull Requests 提交代码

---

## 问题解答

### Q: 我的 skill 和现有的很相似，还要提交吗？

A: 如果你的 skill 提供了新的视角或特定场景优化，欢迎提交。可以在 skill 中说明与现有 skill 的区别。

### Q: 可以提交特定公司的内部工具 skill 吗？

A: 可以，但请确保不包含敏感信息、内部 URL 或专有算法。

### Q: Skill 更新频率有要求吗？

A: 没有硬性要求，但建议跟随技术栈更新。我们会标记过时的 skill。

---

## 获取帮助

- 查看 [文档](./docs/)
- 加入 [Discussions](../../discussions)
- 创建 [Issue](../../issues/new/choose)

感谢你的贡献！🎉
