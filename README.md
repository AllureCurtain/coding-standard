# coding-standard

A personal project documentation and workflow standard, designed for multi-agent development (Claude Code, Codex, Antigravity, and other `AGENTS.md`-compatible agents).
个人项目的文档与开发流程规范，面向多 Agent 协作（Claude Code、Codex、Antigravity 等，统一以 `AGENTS.md` 为入口）设计。

## 内容

| 文件/目录 | 作用 |
| --- | --- |
| `STANDARD.md` | 项目文档与协作规范：文档清单、唯一信息源、issue 驱动开发、worktree 流程、分支与提交规范、多 Agent 适配、版本发布与分级 |
| `GITHUB-SETUP.md` | GitHub 仓库配置规范：分支保护、合并方式、标签、secrets、建库检查清单 |
| `template/` | 新项目模板（含文档骨架、`scripts/new-worktree.sh`、`.github/workflows/ci.yml` 与 `git-conventions.yml`），复制到项目根目录按 `<...>` 填写 |

## 使用方式

```bash
# 复制模板到项目根目录（注意用 `template/.`，`template/*` 会漏掉 .github/ 等点开头的文件）
cp -r template/. /path/to/new-project/
```

然后按占位符 `<...>` 填写，删掉用不到的文件（按 `STANDARD.md` 的分级表取舍）。仓库层面的配置同时参考 `GITHUB-SETUP.md` 的检查清单。

## 设计要点

- **唯一信息源**：每条信息只写在一个地方，其他文件引用而不是重复。
- **多 Agent 统一入口**：面向 AI 的规则统一写在 `AGENTS.md`（原生兼容 Claude Code、Codex、Antigravity 等），不维护 `CLAUDE.md` / `GEMINI.md` 平行副本；项目级 Skill 统一放 `.agents/skills/`。
- **issue 驱动 + worktree + Conventional Commits**：一个 PR 一个最小功能点，任务开发在 git worktree 中进行，配合 `rebase merge` 与开箱即用的 `git-conventions.yml` 校验分支名和提交信息。
- **分级**：小脚本只需要 AGENTS.md + README，前后端项目用全套模板。

## License

MIT — see [LICENSE](LICENSE).
