# /deploy — Claude Code Server Deployment Skill

一键部署 Web 应用到远程服务器的 Claude Code Skill。通过 SSH + MCP 自动完成：连接服务器、环境检查、本地构建、上传代码、安装依赖、重启服务、健康验证。

## Features

- **自动识别项目类型** — Node.js (Express/Nest/Next)、Vue/React 前端、Python 后端
- **多种部署模式** — `check`（仅检查）、`build`（构建+上传）、`full`（完整部署）
- **安全优先** — 上传前确认、不覆盖 .env、失败自动中断、提供回滚方法
- **智能复用** — 优先使用项目已有的 `deploy/` 脚本

## Usage

```
/deploy                    # 完整部署
/deploy check              # 仅检查服务器环境
/deploy build              # 构建+上传，不重启
/deploy backend-only       # 只部署后端
/deploy frontend-only      # 只部署前端
/deploy skip-build         # 跳过构建，上传已有产物
```

## Prerequisites

1. **MCP SSH Manager** — 提供 SSH 连接能力

   ```bash
   npm install -g mcp-ssh-manager
   claude mcp add ssh-manager -- mcp-ssh-manager
   ```

2. **SSH 密钥** — 本地到服务器的免密登录已配置

3. **服务器环境** — Node.js、PM2、Nginx 已安装

## Installation

将 `SKILL.md` 复制到 Claude Code 的 skills 目录：

```bash
# macOS / Linux
mkdir -p ~/.claude/skills/deploy
cp SKILL.md ~/.claude/skills/deploy/

# Windows
mkdir %USERPROFILE%\.claude\skills\deploy
copy SKILL.md %USERPROFILE%\.claude\skills\deploy\
```

重启 Claude Code 对话即可使用 `/deploy`。

## Workflow

```
Phase 0: 上下文同步
  ├── 检查 git status
  ├── 识别项目类型
  └── 确定部署目标

Phase 1: 连接服务器 & 环境检查
  ├── SSH 连接测试
  ├── Node.js / PM2 / Nginx 版本
  └── 磁盘 / 内存检查

Phase 2: 本地构建
  ├── 前端: npm install && npm run build
  └── 后端: npm install && npm run build

Phase 3: 上传 & 部署
  ├── 用户确认上传内容
  ├── rsync / scp 上传产物
  └── 服务器 npm install --production

Phase 4: 重启 & 验证
  ├── PM2 restart
  ├── Health check (curl)
  └── 输出部署报告 + 回滚方法
```

## Supported Project Types

| 标识文件 | 项目类型 | 部署策略 |
|---------|---------|---------|
| `client/` + `server/` | 全栈 Node.js | 前后端分别构建部署 |
| `package.json` (vue/react) | 纯前端 SPA | 构建 dist/ 上传 |
| `package.json` (express/nest) | 纯后端 API | 构建 + PM2 部署 |
| `requirements.txt` | Python 项目 | pip install + systemd |
| `Dockerfile` | Docker 项目 | docker build + compose |
| `deploy/` 目录 | 有已有脚本 | 优先执行已有脚本 |

## License

MIT
