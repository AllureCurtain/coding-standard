# 项目文档规范

核心原则：每个环节做正确的事；同一条信息只写在一个地方。

新项目使用方法：把 `template/` 下的内容（含点开头的 `.github/`）复制到项目根目录，按占位符 `<...>` 填写，删掉用不到的文件。注意 `cp -r template/*` 会漏掉点开头的内容，用 `cp -r template/.` 或手动确认 `.github/` 复制成功。

仓库层面的 GitHub 配置（分支保护、合并方式、标签、secrets）见 `GITHUB-SETUP.md`，建库时两份一起看。

## 文档清单

| 文件 | 读者 | 写什么 | 不写什么 |
| --- | --- | --- | --- |
| `AGENTS.md` | AI | 项目一句话、技术栈、目录、常用命令、硬性规则、文档索引、更新规则 | 细节说明、进度、历史 |
| `README.md` | 人 | 项目是什么、怎么跑起来、文档入口 | 架构细节、开发规范 |
| `TODO.md` | AI + 人 | 进行中、下一步、阻塞、最近完成 | 长期规划、已完成的历史流水 |
| `DESIGN.md` | AI + 人 | 视觉规则：颜色、字体、间距、组件状态、响应式、无障碍 | 组件实现代码 |
| `docs/product.md` | AI + 人 | 产品行为：角色、计费规则、页面和功能边界 | 技术实现、接口字段 |
| `docs/architecture.md` | AI + 人 | 模块划分、数据流、前后端边界、认证、部署 | 接口字段明细、表结构明细 |
| `docs/api.md` | AI + 人 | 接口通用约定：鉴权、错误格式、分页、版本 | 每个接口的字段（以 OpenAPI 或共享 Schema 为准） |
| `docs/decisions.md` | AI + 人 | 技术决策：日期、决定、原因、否决的方案 | 实现细节 |
| `docs/development.md` | AI + 人 | 环境搭建、环境变量、完整命令、测试策略、回归清单、发布流程 | 架构说明 |
| `docs/user-guide.md` | 人 | 面向使用者的功能说明和操作步骤 | 技术实现 |
| `frontend/AGENTS.md` | AI | 前端专属约定：目录、状态管理、组件写法、请求封装 | 全局规则 |
| `backend/AGENTS.md` | AI | 后端专属约定：分层、错误处理、migration、测试 | 全局规则 |

对原方案的调整：

- `project-overview.md` 并入 `README.md`。
- `component-api.md` 默认不要。组件的 props 以 TypeScript 类型为准，只有在维护共享组件库时才单独写，或用 Storybook。
- 新增 `docs/api.md`：前后端分离项目里，接口契约是最容易出错的地方。
- 新增 `docs/decisions.md`：防止新会话的 AI 把否决过的方案重新提出来，或者把代码“优化”回去。
- 新增 `docs/product.md`：把角色、业务流程和计费边界从架构和用户指南中分离出来，作为产品行为的唯一来源。
- 新增子目录 `AGENTS.md`：只有在该目录有专属约定时才添加，用来补充根目录规则，避免重复全局规则。

## 唯一信息源

| 信息 | 唯一来源 | 其他地方的做法 |
| --- | --- | --- |
| 接口字段 | 跨语言项目：OpenAPI 文件（如 `backend/openapi.yaml`）；同语言 TS Monorepo：共享 Zod Schema / RPC（或代码导出的 OpenAPI） | `docs/api.md` 只写通用约定 |
| 产品行为 | `docs/product.md` | `README.md` 和 `docs/user-guide.md` 只做摘要或操作说明 |
| 表结构 | migration 文件 | `architecture.md` 只列核心实体和关系 |
| 设计 token | 样式入口或 token 文件（如 `frontend/src/styles/tokens.css`、Tailwind `@theme` 或 `tokens.ts`） | `DESIGN.md` 写使用规则，并链接到对应文件 |
| 环境变量 | `.env.example` | `development.md` 说明含义 |
| 完整命令 | `docs/development.md` | `AGENTS.md` 只列 4 到 6 个最常用的 |
| 分支命名、提交信息、worktree 流程 | 项目根 `AGENTS.md`（规则与正则）；`docs/development.md`（前缀释义表与示例） | 不在两处重复规则正文 |
| 当前进度 | `TODO.md` | 不写进各 agent 的 memory |

## TODO.md 规则

- 固定分区：进行中、下一步、阻塞、最近完成。
- “最近完成”只保留 10 条，旧的直接删掉，git 历史里还能查到。
- 每条任务写清楚完成标准，必要时注明涉及前端、后端还是两者。
- 更新时机：开始任务、完成任务、会话结束前，都要更新。代码和 TODO 放在同一个 PR 里，并随对应的逻辑变更提交。

## 语言

项目文档（AGENTS.md、TODO.md、README、DESIGN.md、docs/、代码注释、commit message）统一用英文，方便开源发布和国际化读者；全局规范文档本身（本文件）可以用中文。新项目从 template/ 复制出来的内容已经是英文。

## 开发方式

所有项目默认用 issue 驱动开发：

- 动代码前先定一个 issue，把完成标准写清楚。TODO.md 里的条目和 issue 一一对应：issue 里写讨论过程和验收细节，TODO 里只写状态。
- 一个 PR 只做一个最小功能点（或一个 issue 的完整闭环）。发现一个 PR 要改两件不相干的事，拆成两个。
- 一个 PR 可以包含多个 commit，按逻辑步骤拆分（如 migration、实现、测试、文档各是各的），rebase 合并后历史仍然清晰。
- issue 和 PR 模板在 `template/.github/`：三个 issue 模板（bug、feature、discussion）和一个 PR 模板，都是极简骨架。discussion 模板的结论落成后记录到 `docs/decisions.md`。不走 GitHub issue 的项目（见下面的 solo 分级）把 `.github/` 删掉即可。

### Solo 项目的分级

单人维护的项目可以不建 GitHub issue——多一跳、收益小。但本地必须有等价逻辑：

- TODO.md 的条目照常写清完成标准，承担 issue 的"范围与验收"职责。
- PR 照常走 worktree + 分支 + 模板，讨论和决策依据写进 PR 正文或 docs/decisions.md，不留在会话里。
- 项目开始有第二个维护者时，切回完整 issue 驱动。

### worktree 流程

- 项目根下建 `.worktrees/` 目录并加入 `.gitignore`，所有开发都在 worktree 里进行，不直接在主工作区写代码。
- 仓库初始化阶段可以在一个专用 bootstrap 分支上完成仓库和文档初始设置；这个分支也必须遵循下面的分支命名规则。`main` 建立后，所有任务都必须使用 worktree。
- 每个任务（issue/PR）新建一个 worktree：`git worktree add .worktrees/wallet-holds -b feat/wallet-holds`。一律基于最新的 `main` 创建——创建前先同步本地 main（`git pull`）。**禁止直接在 main 上提交代码**，main 只接收合并。
- worktree 目录名使用不含 `/` 的任务 slug（通常与分支描述相同）；分支名仍然遵循下面的分支命名规则。
- 新建 worktree 不会自动带入被 `.gitignore` 忽略的 `.env` 和依赖目录；切入后需先复制/软链根目录 `.env` 并安装依赖（`template/scripts/new-worktree.sh` 已提供通用自动化脚本，包含分支名校验、同步 `main`、建 worktree 与软链 `.env`）。
- 做完一个 PR 的最小功能点就 push、开 PR；PR 合并后这个 worktree 即可删除（`git worktree remove .worktrees/<任务名>`）。
- 合并后同步本地 main 和 GitHub 的 main 到最新，保证下一个新建的 worktree 基于最新代码。
- 一个 worktree 只挂一个任务；并行做多件事就开多个 worktree，不要在一个 worktree 里混两个不相干的改动。

### 分支命名

规则的完整正文以 `template/AGENTS.md` 的 "Workflow" 一节为准（进入项目后唯一来源是项目自己的根 `AGENTS.md`，前缀释义表与示例放 `docs/development.md`）。要点：

- 一律小写 ASCII，格式 `<type>/<kebab-case-description>`，type 限 `feat`、`fix`、`docs`、`refactor`、`test`、`chore`、`build`、`ci`、`perf`。
- 描述写清楚交付结果，不用 `work`、`tmp`、`update` 之类无信息量的名称；issue 编号不写进分支名，用 `Closes #123` / `Refs #123` 关联。
- 一个分支只对应一个 issue/PR；任务范围改变先改名或重新开分支。

### 提交信息（Commit messages）

规则的完整正文以 `template/AGENTS.md` 的 "Workflow" 一节为准（进入项目后唯一来源是项目自己的根 `AGENTS.md`）。与默认 `rebase merge` 配套，每个 commit 都会直接进入 `main` 历史，要点：

- 采用极简 Conventional Commits：`<type>[(scope)]: <summary>`，type 与分支命名共用同一套 9 个前缀（`feat`、`fix`、`docs`、`refactor`、`test`、`chore`、`build`、`ci`、`perf`），不维护两套词表。
- 可选 `scope` 用小写 ASCII（如 `feat(auth): add token refresh`）；`summary` 用英文祈使句小写开头、≤ 72 字符、末尾不加句号。
- 破坏性变更在 type/scope 后加 `!`（如 `feat(api)!: ...`），并在正文中用 `BREAKING CHANGE:` 脚注说明迁移方式。
- 一个 commit 只做一处逻辑变更；改动原因不言自明时无需正文，否则在正文解释 *why*。
- 提交信息与 PR 正文不附带任何 AI 或工具署名行（`Co-Authored-By`、`Generated with ...`、session trailer 等）。
- `template/.github/workflows/git-conventions.yml` 提供零第三方依赖的 PR 自动化检查，开箱校验分支名、提交标题格式与提交正文无 AI 署名。

## 版本与发布（按需）

仅在项目对外发包、发二进制或有下游调用方时启用；纯内部项目或持续部署的应用可跳过。

- 版本号遵循 SemVer（`vMAJOR.MINOR.PATCH`），由 Conventional Commits 决定升级位（`fix` → patch、`feat` → minor、`!` / `BREAKING CHANGE` → major）。
- 对外发布时维护 `CHANGELOG.md`（Keep a Changelog 格式）或用 GitHub Releases 记录面向用户的变更；不把历史发布流水堆进 `TODO.md`。

## 测试中的路径与环境

- 测试**绝不**写入本机的绝对路径、盘符、用户名、机器名、IP，或外部项目的内部路径/编号。写进仓库的一切都在公开范围，本机信息进了测试就等于泄露。
- 需要临时目录时用框架提供的机制（`tempdir`、`tmp_path`、`mkdtemp` 等）或用环境变量注入，任何机器特定值都不进测试代码。
- 示例性路径一律用中性占位（如 `C:\projects\my-app`、`/home/user/project`），不用真实存在的目录。
- 测试断言同理不依赖本机环境特征（用户名、机器名、本机 IP）。
- 已存在的老测试里发现这类痕迹，按普通改动清理；进过 git 历史的单独评估。

## 文档该不该提交

- **提交**：`AGENTS.md`、`TODO.md`、`DESIGN.md`、docs/ 下的文档、README。这些是项目的共享事实，团队和 AI 都要读同一份，agents.md 规范的定位就是"给 agent 的 README"，开源项目普遍提交。
- **不提交**：`.env` 等密钥类文件；本机/个人覆盖放 `AGENTS.override.md` 或 `AGENTS.local.md` 并加入 `.gitignore`（`template/.gitignore` 已内置；注意不要创建 `CLAUDE.local.md`，它会阻断 Claude Code 读取 `AGENTS.md`）。本地笔记、草稿、溯源记录放 `local-notes/`，加进 `.git/info/exclude`——不写进 `.gitignore`，公开仓库的忽略列表里不留本地专属规则。
- **TODO.md 默认提交**：它是项目的共享进度日志（进行中/阻塞/最近完成），对协作者和后续会话的 AI 都有价值。如果某个项目把 TODO 当纯个人便签用，可以不提交，但默认提交。

## 分级

| 项目类型 | 需要的文件 |
| --- | --- |
| 小脚本、工具 | `AGENTS.md`、`README.md` |
| 单端中型项目 | 再加 `TODO.md`、`docs/architecture.md`、`docs/development.md`、`docs/decisions.md` |
| 前后端项目 | 全套 |
| Monorepo 项目 | 全套；子目录 `AGENTS.md` 按实际结构放置（如 `apps/web/`、`apps/server/`、`packages/*/`） |

`docs/product.md` 只在产品有角色、计费、多主体流程时才需要；单用户工具类项目没有这些内容，功能边界写进 `docs/user-guide.md` 或 `README.md` 即可。

## AGENTS.md 与多 Agent 适配

本规范面向多 Agent 协作（Claude Code、Codex、Antigravity 及其他支持 `AGENTS.md` 规范的工具），核心原则是**单一入口、零副本**：

- **唯一项目指令文件**：面向 AI 的项目规则只写在 `AGENTS.md`（及按需的子目录 `AGENTS.md`），不要在仓库内同时维护 `CLAUDE.md`、`GEMINI.md` 等平行副本，避免规则漂移。
- **Codex**：原生按仓库根目录到当前工作目录的层级加载 `AGENTS.md`；本机临时覆盖支持 `AGENTS.override.md`（已加入 `.gitignore`）。
- **Claude Code**：原生读取 `AGENTS.md`（需 ≥ 2.1.281），但前提是项目目录链中不存在 `CLAUDE.md`、`.claude/CLAUDE.md`、`CLAUDE.local.md`——三者任一存在都会阻断 `AGENTS.md` 加载，因此仓库内绝不创建这些文件（用户级的 `~/.claude/CLAUDE.md` 不受影响）。
- **Antigravity（及 Gemini 系工具）**：原生读取 `AGENTS.md`。如某个旧工具链强制要求 `GEMINI.md`，**不得复制规则正文**，只放 1–2 行薄指针（例如 `Follow AGENTS.md in this directory.`），保持 `AGENTS.md` 为唯一信息源。
- **仓库内共享 Skill**：项目自带的多步或特定场景流程（超过约 15 行，例如发版、数据库迁移、视觉验收、多平台打包）一律下沉到 `.agents/skills/<skill-name>/SKILL.md` 按需加载，供多 Agent 共同发现和使用，不塞进常驻 `AGENTS.md`，也不在 `.claude/skills/`、`.codex/skills/`、`.gemini/skills/` 间维护多份拷贝。
- **分层、篇幅与按需阅读**：子目录只有在需要专属约定时才创建 `AGENTS.md`，只补充局部约定，不重复根规则；根目录 `AGENTS.md` **推荐控制在 80 行以内（硬上限 150 行）**，优先用代码、类型、linter、测试和 CI 代替长散文规则；并在 `AGENTS.md` 中明确**按需翻阅 `docs/` 与 `DESIGN.md`**（不要每次开局预读全部文档）。

## 和全局配置的分工

| 位置 | 放什么 |
| --- | --- |
| 全局用户规则（按机器维护） | 跨项目通用的极简底线：无 AI 署名、工具/浏览器路由、不可逆操作确认（不塞具体代码仓流程，以免污染非代码会话） |
| 全局共享 Skills（按机器维护） | 跨项目可复用技能，唯一真相源统一放在 `~/.agents/skills/` |
| 全局 Git Hooks（按机器维护） | 跨所有 Agent 的机械防呆门禁（如拦截 AI 署名、在 worktree 仓拦截 `main` 直提） |
| 项目文档（本规范 `AGENTS.md` + `docs/`） | 这个项目的事实、约定、进度、决策 |
| Agent 记忆（各工具内置 memory） | 个人习惯与历史反馈，不放项目进度和架构事实 |

两者冲突时一律以项目 `AGENTS.md` 为准。多 Agent 机器上的三层全局配置推荐统一收敛、避免副本漂移：

1. **全局规则（Rules）**：集中维护在一处（如 `~/.config/agent-rules/global.md`），再软链接到各 Agent 全局入口：
   - **Claude Code**：`~/.claude/CLAUDE.md` 与 `~/.claude/rules/*.md`（无 `paths:` 作用域的规则在会话启动时自动加载）
   - **Codex**：`~/.codex/AGENTS.md`
   - **Antigravity**：`~/.gemini/config/plugins/<name>/rules/AGENTS.md`（全局配置根目录为 `~/.gemini/config/`，插件默认自动启用）
   - **Gemini CLI（如单独使用）**：`~/.gemini/GEMINI.md`
2. **全局技能（Skills）**：所有跨 Agent 通用技能以 `~/.agents/skills/` 为唯一真相源（Codex、Antigravity、Gemini CLI 原生共同发现）。若需让仅读取 `~/.gemini/config/skills/` 的客户端（如 `Gemini.app`）也使用其中部分技能，可按需从 `~/.gemini/config/skills/<name>` 软链指向 `~/.agents/skills/<name>`（注意跳过会引发自调用循环的派发类技能）。
3. **全局 Git Hooks**：通过 `git config --global core.hooksPath ~/.config/agent-hooks/git` 启用跨 Agent 通用钩子（如 `commit-msg` 拦截 AI 署名、`pre-commit` 在启用 worktree 规范的仓库拦截 `main` 直提），并在脚本末尾链式调用各仓库自带的 `.git/hooks/<name>` 保持兼容。

全局配置按机器各自维护，不进本仓库；本规范的唯一信息源是 GitHub 上的 `coding-standard` 仓库，各台机器通过 clone/pull 同步。
