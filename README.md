# coding-standard

A personal project documentation and workflow standard, designed for AI-agent-assisted development.
个人项目的文档与开发流程规范，围绕 AI 辅助开发（AGENTS.md 优先）设计。

## 内容

| 文件/目录 | 作用 |
| --- | --- |
| `STANDARD.md` | 项目文档规范：文档清单、唯一信息源、issue 驱动开发、worktree 流程、分支命名、分级 |
| `GITHUB-SETUP.md` | GitHub 仓库配置规范：分支保护、合并方式、标签、secrets、建库检查清单 |
| `template/` | 新项目模板，复制到项目根目录按 `<...>` 占位符填写 |

## 使用方式

```bash
# 复制模板到项目根目录（注意用 `template/.`，`template/*` 会漏掉 .github/ 等点开头的文件）
cp -r template/. /path/to/new-project/
```

然后按占位符 `<...>` 填写，删掉用不到的文件（按 `STANDARD.md` 的分级表取舍）。仓库层面的配置同时参考 `GITHUB-SETUP.md` 的检查清单。

## 设计要点

- **唯一信息源**：每条信息只写在一个地方，其他文件引用而不是重复。
- **AGENTS.md 优先**：面向 AI 的规则集中在 `AGENTS.md`（需要 Claude Code ≥ 2.1.281 或任何原生支持 AGENTS.md 的 agent），不维护 CLAUDE.md 副本。
- **issue 驱动 + worktree**：一个 PR 一个最小功能点，任务开发在 git worktree 中进行，main 只接收合并。
- **分级**：小脚本只需要 AGENTS.md + README，前后端项目用全套模板。

## License

MIT — see [LICENSE](LICENSE).
