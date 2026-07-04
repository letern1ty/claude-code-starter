<h1 align="center">Claude Code Starter Kit</h1>

<p align="center">
  <b><a href="https://claude.com/claude-code">Claude Code</a> 开箱即用配置模板</b><br>
  设置 · 钩子 · 技能 · MCP · 无痛多机迁移
</p>

<p align="center">
  <img alt="License" src="https://img.shields.io/badge/license-MIT-blue.svg">
  <img alt="Claude Code" src="https://img.shields.io/badge/Claude%20Code-ready-7C3AED">
  <img alt="Platform" src="https://img.shields.io/badge/platform-macOS%20%7C%20Linux%20%7C%20WSL-lightgrey">
  <img alt="PRs Welcome" src="https://img.shields.io/badge/PRs-welcome-brightgreen.svg">
</p>

<p align="center">
  <a href="#-快速开始">快速开始</a> ·
  <a href="#-内容一览">内容一览</a> ·
  <a href="#-多机同步">多机同步</a> ·
  <a href="docs/">文档</a> ·
  <a href="README.md">English</a>
</p>

---

## 为什么有这个项目

你把 Claude Code 调得很顺手——一份精调的 `settings.json`、几个钩子、自定义技能、一两个 MCP 服务。
然后你换了台电脑，或者同事问"你的配置怎么搞的？"，才发现这些配置散落在 `~/.claude/` 下面，
**还夹着机器相关的绝对路径和密钥**。

**Claude Code Starter Kit** 就是为这套配置准备的干净、有文档、安全优先的模板。
Fork 它、填进你自己的值——你的 Claude Code 配置就变成了一个可移植、可版本管理、可分享的东西。

> 还不熟 Claude Code 配置？这个仓库同时是一份**导览**：每个模板都配了对应文档，
> 讲清楚 `settings.json`、钩子、技能、MCP 到底怎么拼在一起。

## ✨ 特性

- 🧩 **设置模板** —— 一份合理的 `settings.json` 基线，可逐步扩展
- 🪝 **钩子食谱** —— 自动格式化、命令日志、测试拦截等可直接复制的配方
- 🛠️ **技能脚手架** —— 一个可用的示例技能 + 编写指南
- 🔌 **MCP 配置** —— `.mcp.json` 模板，**零密钥**（只有环境变量占位符）
- 💻 **多机同步** —— 完整迁移指南 + 脚本，新机器几分钟搞定
- 🔒 **安全优先** —— `.gitignore` 专门设计成"让泄露密钥变难"
- 📚 **全套文档** —— 五份专题指南，不含糊

## 🚀 快速开始

```bash
# 1. 用模板创建仓库（GitHub 上点 "Use this template"）或直接 clone
git clone https://github.com/<你>/claude-code-starter.git
cd claude-code-starter

# 2. 预览安装器会做什么 —— 不改动任何文件
./scripts/install.sh --dry-run

# 3. 安装：先备份现有 ~/.claude 配置，再应用模板
./scripts/install.sh

# 4. 本地填入密钥（这些文件被 git 忽略，永不提交）
cp templates/.mcp.json.example ~/.claude/.mcp.json
$EDITOR ~/.claude/.mcp.json        # 在这里填真实 token

# 5. 重启 Claude Code
```

完成。`settings.json` 里列的插件会在首次启动时从各自 marketplace 自动重装。

## 📂 仓库结构

```
claude-code-starter/
├── README.md / README.zh-CN.md
├── LICENSE                       # MIT
├── CONTRIBUTING.md
├── .gitignore                    # 安全基石 —— 务必读一遍
├── templates/                    # 脱敏后的开箱配置
│   ├── settings.json             # 全局设置基线
│   ├── settings.local.json.example
│   ├── .mcp.json.example         # MCP 服务，只有环境变量占位符
│   └── CLAUDE.md.example         # 全局指令
├── skills/
│   ├── hello-world/              # 可用的示例技能
│   └── platform-ui/              # shadcn + Tailwind v4 新平台开发工序 skill
├── scripts/
│   ├── install.sh                # 引导安装（支持 --dry-run）
│   └── backup.sh                 # 安全快照 ~/.claude
└── docs/
    ├── settings-reference.md     # settings.json 字段详解
    ├── hooks-guide.md            # 钩子详解 + 食谱
    ├── skills-guide.md           # 技能原理与编写
    ├── mcp-guide.md              # 安全配置 MCP
    ├── migration-guide.md        # 迁移到新机器
    └── faq.md
```

## 🧩 内置 Skills

| Skill | 功能 | 触发 |
| --- | --- | --- |
| `hello-world` | 最小示例 skill，可作为编写自己 skill 的模板 | `/hello-world` |
| `platform-ui` | 基于 shadcn/ui + Tailwind CSS v4 的新平台（greenfield）开发工序：输入契约、适用性检测（antd/MUI 存量项目自动退出）、P0–P6 阶段合同、registry 指南（含鉴权降级）、Radix Colors token 映射、可贴 PR 的质量清单 | `/platform-ui <平台需求一句话>` |

## 🧰 内容一览

| 模块 | 说明 | 文档 |
|------|------|------|
| **设置** | model、主题、权限、钩子的合理基线 | [settings-reference.md](docs/settings-reference.md) |
| **钩子** | 在生命周期事件上跑命令；附可直接粘贴的配方 | [hooks-guide.md](docs/hooks-guide.md) |
| **技能** | 一个文件夹 + 一个 `SKILL.md`；含示例 | [skills-guide.md](docs/skills-guide.md) |
| **MCP** | 外部工具接入；模板只用 `${环境变量}` 占位 | [mcp-guide.md](docs/mcp-guide.md) |

## 💻 多机同步

这正是本仓库做成 dotfiles 形态的原因。流程：

1. Fork → 把你自己（脱敏后）的配置放进 `templates/`
2. 新机器：`git clone` → `./scripts/install.sh`
3. 补本机密钥（`.mcp.json`、`settings.local.json`）—— 这些被 git 忽略
4. `brew install` 钩子依赖的命令行工具
5. 登录 Claude Code

完整步骤（含哪些**不会**迁移：鉴权、会话历史、缓存）见 [migration-guide.md](docs/migration-guide.md)。

## 🔒 安全

本套件假设仓库会**公开**，内置三条规则：

1. **密钥永不进模板。** `.mcp.json`、`settings.local.json`、`*.credentials*`、`.env`
   全在 `.gitignore` 里。真实值只存在 `*.example` 配套文件或本机。
2. **提交的模板里没有机器相关绝对路径**（比如硬编码的 node 路径）。
3. **`install.sh` 写入前先备份**，现有 `~/.claude` 会快照到 `~/.claude.backup.<时间戳>`。

> ⚠️ 首次 push 前跑一下 `git grep -nE '(sk-|figd_|ghp_|xox|AKIA)'` 抓漏网 token。
> 一旦提交过密钥，**立即重置它**—— git 历史是永久的。

## 🤝 贡献

欢迎钩子配方、示例技能、平台修复。见 [CONTRIBUTING.md](CONTRIBUTING.md)。

## 📄 License

[MIT](LICENSE) —— 随便用、随便 fork、随便发。

---

<p align="center"><sub>与 Anthropic 无关。"Claude" 和 "Claude Code" 是 Anthropic 的商标。</sub></p>
