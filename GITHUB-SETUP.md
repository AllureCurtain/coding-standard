# GitHub 仓库配置规范

新仓库建好后按这份清单配置。所有项目共用；以 rove（私有仓库转公开）的实测为基准。

核心原则：先把防线性的几项配上，其余的等真有外部贡献者再说。

## 应该配置的

这几项决定 main 不会被推脏，且不用花钱（public 仓库全免费）：

| 配置 | 位置 | 设置 |
| --- | --- | --- |
| 仓库可见性 | Settings → General → Danger Zone | public。私有免费账号**没有**分支保护，且 Actions 按分钟计费；public 后两者都免费 |
| 分支保护 | Settings → Branches → Add rule | 分支名 `main`，勾选下面四项 |
| └ Require a pull request | | 强制所有改动走 PR，禁止直推 main（**solo 仓库切勿勾选 Require approvals**，否则自己无法合并 PR） |
| └ Require status checks | | 勾选 CI job 名（**必须和 workflow 里的 job name 完全一致**，先让 CI 跑一次名字才会出现在候选列表里；`template/` 默认提供 `ci` 与开箱即用的 `conventions` 两个 job） |
| └ Require branches up to date | | 合并前要求分支基于最新 main |
| └ （可选）Require linear history | | 只在全部走 squash/rebase merge 时开；用 merge commit 就别开 |
| 自动删分支 | Settings → General → Pull Requests | 打开 "Automatically delete head branches"，省掉每次 PR 后手动删分支 |
| 合并方式 | Settings → General → Pull Requests | 默认 **rebase merge**：规范要求 PR 内 commit 按逻辑步骤拆分，线性历史每个 commit 都有意义；merge commit 适合 commit 较乱但想保留 PR 边界的情况。一仓只用一种 |

## 自动生成、不用管的

- **9 个默认 issue 标签**：`bug` `documentation` `duplicate` `enhancement` `good first issue` `help wanted` `invalid` `question` `wontfix`，建库即存在，不用配置。
- **Actions 默认权限**：fork PR 只读 `GITHUB_TOKEN`、首次贡献者跑 CI 需审批，默认就是安全的。
- **License 检测**：仓库里有 `LICENSE` 文件 GitHub 自动识别，无需配置。

## 按需配置

| 项 | 什么时候要 | 说明 |
| --- | --- | --- |
| Secrets | workflow 里写了 `secrets.X` | Settings → Secrets and variables → Actions。**secrets 不随仓库迁移/模板复制**，每个仓库要单独配；没配的引用拿到的是空字符串 |
| Variables | workflow 里写了 `vars.X` | 同上，非敏感配置项 |
| SECURITY.md + 私有漏洞上报 | 项目处理用户密钥/凭据 | 仓库根放 `SECURITY.md`；Security → Advisories 开 private vulnerability reporting |
| Issue 表单 | 开始收外部 bug report | `template/.github/` 自带 markdown 模板，内部使用够了；外部报告多了再升级为 YAML 表单 + `config.yml` 引流（参考 vite/uv 的做法） |
| 自定义标签 | 需要按模块/优先级分流 | 如 `area:web`、`priority:high`。`gh label create`。默认 9 个通常够用 |
| Dependabot | 依赖多且愿意定期合并 | `.github/dependabot.yml`，按生态（cargo/npm/pip）各配一段；solo 项目可以不开，太吵 |
| CODEOWNERS | 有多个维护者 | `.github/CODEOWNERS`，solo 不需要 |
| Discussions | 想要社区问答区 | 默认关着，需要再开 |
| Environments | 需要部署审批门禁 | solo 项目一般用不到 |
| Wiki | — | 建议**关**：文档在仓库里受 git 管理，Wiki 是游离的第二份事实 |

## 仓库基本信息

建库时顺手填，都在 Settings → General 或仓库首页齿轮图标：

- **Description**：一句话说清是什么，会出现在搜索结果和分享卡片里。
- **Topics**：5-10 个关键词（语言、领域），影响可发现性。
- **Website / Homepage**：有文档站或演示地址就填。

## gh CLI 速查

能敲命令就别点网页：

```bash
gh repo view --json visibility,deleteBranchOnMerge,squashMergeAllowed   # 看当前配置
gh api repos/{owner}/{repo} -X PATCH -F delete_branch_on_merge=true     # 开自动删分支
gh label list                                                           # 看标签
gh label create "area:web" --color 0e8a16 -d "Web related"              # 加标签
gh secret set MY_KEY                                                    # 加 secret（stdin 输入）
gh variable set MY_VAR -b "value"                                       # 加 variable
gh api repos/{owner}/{repo}/branches/main/protection                    # 查分支保护（private+免费=403）
```

## 检查清单（可复制到建库 issue）

```markdown
- [ ] 仓库设为 public（或确认付费计划支持私有分支保护）
- [ ] Description + topics 填好
- [ ] LICENSE 文件就位且署名正确
- [ ] main 分支保护：PR 必走（solo 不勾 Require approvals）+ CI 检查必过 + 分支需最新
- [ ] 自动删分支已打开
- [ ] 合并方式只保留一种
- [ ] CI 跑过一次，确认 job 名与保护规则一致
- [ ] workflow 引用的 secrets/vars 已配置（或确认用默认值可接受）
- [ ] `.github/` 模板与 workflow 就位（`template/` 自带 `workflows/ci.yml` 和开箱校验分支名与提交信息的 `workflows/git-conventions.yml`；不走 issue 的 solo 项目可只保留 PR 模板与 workflows）
- [ ] （可选）SECURITY.md、YAML issue 表单、Discussions
```

## 和 STANDARD.md 的分工

本文件管**仓库这一层**（GitHub 平台配置），`STANDARD.md` 管**仓库里的内容**（文档、分支命名、worktree、issue 驱动）。两者建库时一起看。
