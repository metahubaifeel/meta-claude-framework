# 快速开始指南

本指南帮助你在 5 分钟内开始使用 ECC 框架。

## 安装

### 前提条件

- 已安装 [Claude Code CLI](https://docs.anthropic.com/claude-code)
- Git
- Bash (Linux/macOS) 或 Git Bash (Windows)

### 安装步骤

```bash
# 1. 克隆仓库
git clone https://github.com/yourusername/everything-claude-code.git
cd everything-claude-code

# 2. 运行安装脚本
./install.sh

# 3. 验证安装
claude-skill list
```

## 基本使用

### 1. 使用 Plan 命令

```bash
# 让 planner agent 帮你规划任务
claude /plan "创建一个用户认证系统"
```

### 2. 使用 TDD 工作流

```bash
# 启动 TDD 模式
claude /tdd "实现密码重置功能"
```

### 3. 代码审查

```bash
# 审查当前代码变更
claude /code-review
```

## 项目结构

安装后，你的 `~/.claude/` 目录将包含：

```
~/.claude/
├── skills/          # 技能库
├── agents/          # 代理定义
├── rules/           # 规则体系
└── commands/        # 快捷命令
```

## 常用命令

| 命令 | 用途 |
|------|------|
| `/plan` | 创建实现计划 |
| `/tdd` | TDD 开发模式 |
| `/code-review` | 代码审查 |
| `/e2e` | E2E 测试 |
| `/security` | 安全扫描 |

## 下一步

- 阅读 [完整文档](./README.md)
- 学习 [如何创建 skill](./creating-skills.md)
- 查看 [示例项目](./examples/)

## 故障排除

### 安装失败

检查 Claude Code CLI 是否已安装：
```bash
which claude
```

### Skill 未生效

重启 Claude Code：
```bash
claude --restart
```

## 获取帮助

- [GitHub Issues](https://github.com/yourusername/everything-claude-code/issues)
- [Discussions](https://github.com/yourusername/everything-claude-code/discussions)
