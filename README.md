# Everything Claude Code (ECC)

> 一个完整的 Claude Code 开发纪律框架 —— 让 AI 在写代码之前，先走完专业开发者该走的流程。

[![Skills](https://img.shields.io/badge/Skills-57-blue)](./skills)
[![Agents](https://img.shields.io/badge/Agents-13-green)](./agents)
[![Rules](https://img.shields.io/badge/Rules-9-orange)](./rules)
[![License](https://img.shields.io/badge/License-MIT-yellow)](./LICENSE)

---

## 🎯 核心理念

**"先规划，后编码；先测试，后提交；先审查，后合并"**

这个框架通过三层体系，强制 AI 遵循专业开发流程：

```
┌─────────────────────────────────────────────────────────┐
│  Rules (规则层) - "必须遵守的纪律"                         │
│  ├── 编码风格 (不可变性、函数<50行、文件<800行)             │
│  ├── 测试要求 (TDD、覆盖率≥80%)                           │
│  ├── 安全检查 (提交前必须扫描)                            │
│  └── Git 工作流 (commit 规范、PR 流程)                    │
├─────────────────────────────────────────────────────────┤
│  Skills (技能层) - "具体怎么做的参考"                       │
│  ├── 语言特定 (Go/Python/TypeScript 模式)                 │
│  ├── 框架特定 (Django/Spring/Next.js)                     │
│  └── 领域特定 (API设计、安全审查、数据库优化)               │
├─────────────────────────────────────────────────────────┤
│  Agents (代理层) - "专业领域的AI专家"                       │
│  ├── planner - 实现规划                                   │
│  ├── tdd-guide - TDD 指导                                 │
│  ├── code-reviewer - 代码审查                             │
│  └── security-reviewer - 安全分析                         │
└─────────────────────────────────────────────────────────┘
```

---

## 🚀 快速开始

### 安装

```bash
# 克隆仓库
git clone https://github.com/yourusername/everything-claude-code.git

# 安装到 Claude Code
./install.sh

# 或使用特定语言安装
./install.sh golang python typescript
```

### 验证安装

```bash
# 检查 skills 是否加载
claude-skill list

# 检查 agents 是否可用
claude-agent list
```

---

## 📚 框架组成

### 1. Skills (57个)

**语言相关:**
- `golang-patterns` - Go 惯用模式
- `python-patterns` - Pythonic 代码
- `typescript-patterns` - TypeScript 最佳实践

**框架相关:**
- `django-patterns` / `django-tdd` / `django-security`
- `springboot-patterns` / `springboot-tdd` / `springboot-security`
- `frontend-patterns` - React/Next.js/状态管理

**领域特定:**
- `api-design` - REST API 设计模式
- `e2e-testing` - Playwright E2E 测试
- `security-review` - 安全审查清单
- `database-migrations` - 数据库迁移最佳实践

### 2. Agents (13个)

| Agent | 用途 | 触发时机 |
|-------|------|---------|
| `planner` | 实现规划 | 复杂功能、重构 |
| `tdd-guide` | TDD 指导 | 新功能、Bug 修复 |
| `code-reviewer` | 代码审查 | 写代码后立即 |
| `security-reviewer` | 安全分析 | 提交前 |
| `build-error-resolver` | 修复构建错误 | 构建失败时 |
| `e2e-runner` | E2E 测试 | 关键用户流程 |
| `refactor-cleaner` | 死代码清理 | 代码维护 |
| `doc-updater` | 文档更新 | 更新文档时 |

### 3. Rules (规则体系)

**通用规则:**
- `coding-style.md` - 编码风格 (不可变性、文件组织)
- `testing.md` - 测试要求 (80% 覆盖率、TDD)
- `security.md` - 安全准则 (提交前检查清单)
- `git-workflow.md` - Git 工作流 (commit 规范)
- `performance.md` - 性能优化 (模型选择策略)

**工作流:**
- `continuous-loop-workflow.md` - 无限自动化工作流
- `development-workflow.md` - 完整开发流程

---

## 🔄 典型工作流

### 功能开发流程

```
1. Plan (规划)
   └── planner agent 创建实现计划
       └── 输出: implementation-plan.md

2. TDD (测试驱动开发)
   └── tdd-guide agent 写测试 → 实现 → 重构
       └── 验证: 覆盖率 ≥ 80%

3. Code Review (代码审查)
   └── code-reviewer agent 检查
       └── 阻塞: CRITICAL/HIGH 问题

4. Security Review (安全审查)
   └── security-reviewer agent 扫描
       └── 阻塞: CRITICAL 安全问题

5. Commit (提交)
   └── 自动检查通过 → git commit
```

### 无限自动化工作流

> 适用于独立任务，无需用户确认

```javascript
while (有待办任务) {
  1. 读取下一个任务
  2. 执行开发 (plan → tdd → review)
  3. 自动测试
  4. 更新状态 (.workflow/state.json)
  5. git commit
  6. 继续下一个
}
```

---

## 🛠️ 使用示例

### 示例 1: 添加新功能

```bash
User: "添加用户登录功能"

AI:
1. [自动] 调用 planner → 创建实现计划
2. [自动] 调用 tdd-guide → 写测试 → 实现 → 重构
3. [自动] 调用 code-reviewer → 审查代码
4. [自动] 调用 security-reviewer → 安全扫描
5. [自动] git commit -m "feat: 添加用户登录功能"
```

### 示例 2: 代码审查

```bash
User: "/code-review"

AI:
1. 运行 git diff 查看变更
2. 检查: 安全性、代码质量、React 模式、性能
3. 输出审查报告:
   - CRITICAL: 0
   - HIGH: 2 (需修复)
   - MEDIUM: 3
   - LOW: 1
```

### 示例 3: E2E 测试

```bash
User: "/e2e 测试用户购买流程"

AI:
1. 分析用户流程 → 生成 Playwright 测试
2. 运行测试 (Chrome/Firefox/Safari)
3. 捕获截图/视频/ trace
4. 生成测试报告
```

---

## 📁 目录结构

```
.
├── skills/                     # 技能库 (57个)
│   ├── golang-patterns/
│   │   └── SKILL.md
│   ├── python-patterns/
│   ├── frontend-patterns/
│   ├── e2e-testing/
│   └── ...
│
├── agents/                     # 代理定义 (13个)
│   ├── planner.md
│   ├── tdd-guide.md
│   ├── code-reviewer.md
│   └── ...
│
├── rules/                      # 规则体系
│   ├── common/                 # 通用规则
│   │   ├── coding-style.md
│   │   ├── testing.md
│   │   └── security.md
│   ├── golang/                 # Go 特定规则
│   ├── python/                 # Python 特定规则
│   └── typescript/             # TypeScript 特定规则
│
├── commands/                   # 快捷命令
│   ├── tdd.md                  # /tdd 命令
│   ├── e2e.md                  # /e2e 命令
│   └── plan.md                 # /plan 命令
│
├── install.sh                  # 安装脚本
├── uninstall.sh                # 卸载脚本
└── README.md                   # 本文档
```

---

## 🎨 核心设计原则

### 1. 不可变性 (Immutability)

```
WRONG:  修改原对象
CORRECT: 返回新对象
```

### 2. 小文件优先

- 200-400 行典型
- 800 行最大限制
- 按功能/领域组织，而非按类型

### 3. 全面错误处理

- 每层都显式处理错误
- UI 层: 用户友好的错误消息
- 服务端: 详细的错误日志
- 绝不静默吞掉错误

### 4. 输入验证

- 系统边界处必须验证
- Schema-based 验证
- Fail fast 原则

---

## 🔧 进阶配置

### 自定义 Quality Gates

```json
// ~/.claude/quality-gates.json
{
  "commit": {
    "required_checks": [
      "security-scan",
      "test-coverage",
      "linting"
    ],
    "thresholds": {
      "test_coverage": 80,
      "security_score": 90
    }
  }
}
```

### Agent 链式调用

```json
// workflow: feature-development
{
  "agents": [
    { "agent": "planner", "stage": "planning" },
    { "agent": "tdd-guide", "stage": "implementation" },
    { "agents": ["code-reviewer", "security-reviewer"], "stage": "review", "parallel": true }
  ]
}
```

---

## 🤝 贡献指南

### 提交新 Skill

1. Fork 本仓库
2. 使用模板创建新 skill: `./scripts/new-skill.sh my-skill`
3. 填写 SKILL.md 内容
4. 运行验证: `./scripts/validate-skill.sh my-skill`
5. 提交 PR

### Skill 质量标准

- [ ] 清晰的概述和用途
- [ ] 至少 3 个可运行的示例
- [ ] 常见陷阱文档化
- [ ] 故障排除部分
- [ ] 通过验证测试

---

## 📜 许可证

MIT License - 详见 [LICENSE](./LICENSE)

---

## 🙏 致谢

- 受 [Superpowers](https://github.com/jessevdk/superpowers) 启发
- 灵感来自专业开发者的最佳实践
- 感谢 Anthropic Claude Code 团队

---

## 🔗 相关资源

- [Claude Code 官方文档](https://docs.anthropic.com/claude-code)
- [MCP (Model Context Protocol)](https://modelcontextprotocol.io/)
- [Awesome MCP Servers](https://github.com/punkpeye/awesome-mcp-servers)

---

> **注意**: 本框架需要 Claude Code CLI 工具。安装请参考 [官方文档](https://docs.anthropic.com/claude-code)。
