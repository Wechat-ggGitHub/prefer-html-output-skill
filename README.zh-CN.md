# prefer-html-output

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](./LICENSE)
[![Made for Claude Code](https://img.shields.io/badge/Made_for-Claude_Code-D97757?logo=anthropic&logoColor=white)](https://claude.com/claude-code)
[![Based on html-effectiveness](https://img.shields.io/badge/Based_on-html--effectiveness-2563EB)](https://github.com/ThariqS/html-effectiveness)
[![Languages](https://img.shields.io/badge/Lang-en_%2F_zh--CN-22C55E)](#)
[![GitHub stars](https://img.shields.io/github/stars/Wechat-ggGitHub/prefer-html-output-skill?style=flat&color=FACC15)](https://github.com/Wechat-ggGitHub/prefer-html-output-skill/stargazers)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-A78BFA.svg)](https://github.com/Wechat-ggGitHub/prefer-html-output-skill/pulls)

> 一个 Claude Code skill，让 agent 在合适场景把输出从 Markdown 换成 HTML —— 基于 [Thariq Shihipar](https://x.com/trq212) 的 [html-effectiveness](https://github.com/ThariqS/html-effectiveness) 20 个示例。

**语言**：[English](./README.md) · [简体中文](./README.zh-CN.md)

---

## 为什么有这个 skill

2026 年 5 月，Anthropic Claude Code 工程负责人 Thariq Shihipar 公开了 [html-effectiveness](https://github.com/ThariqS/html-effectiveness) —— 20 个自包含 HTML 文件，演示 LLM 输出场景下 HTML 比 Markdown 更有效的具体例子。在 20 个头对头对比中，HTML 赢了 17 个。

操作规则是：**有人类读者 → HTML；自动管道消费或协作编辑 → Markdown。**

这个 skill 把这条规则做成 agent 可以真正执行的流程：

1. **识别高价值场景**（周报、PR 评审、方案对比、概念讲解、流程图、设计系统等）
2. **主动提议升级**：一句话提示 agent 准备引用哪个示例
3. **生成 HTML**：参考对应示例风格，落到合适目录，自动打开浏览器

你始终掌控决策 —— skill 不会在你没同意时偷偷换格式。

## 仓库结构

```
prefer-html-output-skill/
├── prefer-html-output/        # 中文版 skill
│   ├── SKILL.md
│   ├── scripts/render.sh      # 落到 文章/、临时/、常驻文件/
│   └── references/
│       ├── scenario-map.md
│       └── examples/01..20-*.html
└── prefer-html-output-en/     # 英文版 skill
    ├── SKILL.md
    ├── scripts/render.sh      # 落到 articles/、temp/、permanent/
    └── references/
        ├── scenario-map.md
        └── examples/01..20-*.html
```

两个版本完全独立，可以同机共存。

## 安装

选你要用的语言版本，安装路径统一是 `~/.claude/skills/<skill 名>/`：

```bash
# 中文版
git clone https://github.com/Wechat-ggGitHub/prefer-html-output-skill.git
cp -r prefer-html-output-skill/prefer-html-output ~/.claude/skills/

# 或英文版
cp -r prefer-html-output-skill/prefer-html-output-en ~/.claude/skills/
```

重启 Claude Code（或开新会话），skill 会出现在可用列表里。

## 工作原理

Agent 每次回复前跑三层检查：

| 层 | 检查内容 | 结果 |
|---|---|---|
| 1 · 硬性排除 | 短回复 / 代码编辑 / 管道输出 / 用户明确要 markdown？ | 静默跳过 |
| 2 · 场景识别 | 是否命中 9 类高价值场景之一？ | 命中 → 进入提议 |
| 3 · 提议 | "这块看起来是周报，要不要参考 #11 status-report 用 HTML？" | 等用户回复 |

用户同意后：agent 先 Read 对应示例文件（避免风格漂移）→ 生成 HTML 到 `/tmp/` → 调用 `scripts/render.sh` 把文件挪到正确目录并打开浏览器。

### 9 大类场景（详见 `references/scenario-map.md`）

1. 方案 / 设计对比（示例 01, 02）
2. 实施计划（16）
3. 代码审查输出（03, 17）
4. 代码理解 / 架构图（04）
5. 设计系统 / 组件展示（05, 06）
6. 原型 / 动画 / 交互（07, 08）
7. 图示 / 流程图（10, 13）
8. 演示 / 报告 / 讲解（09, 11, 12, 14, 15）
9. 临时编辑器（18, 19, 20）

用浏览器打开 `references/examples/NN-*.html` 可以直观看到每个示例长什么样。

## render.sh

路径决策脚本，HTML 文件归位的唯一入口。

```
bash scripts/render.sh <html_file> [--scenario <key>] [--no-open] [--long-term]
```

| 参数 | 作用 |
|---|---|
| `<html_file>` | 必填，agent 先把 HTML 写到 `/tmp/` |
| `--scenario <key>` | 场景关键词（见 `references/scenario-map.md`），决定归档目录 |
| `--no-open` | 不调起浏览器（调试用） |
| `--long-term` | 强制落到 `permanent/html/`，覆盖场景路由 |

**英文版路由**：
- 5 个 longform 场景（`weekly-report`、`incident-report`、`concept-explainer`、`feature-explainer`、`slide-deck`）→ `./articles/<YYYY-MM-DD>/`
- 其他 → `./temp/html-output/`
- `--long-term` → `./permanent/html/`

**中文版路由**（绑定 CLAUDE.md 规则，仅在 `ClaudeCode/` 项目树内生效）：
- longform → `./文章/<YYYY-MM-DD>/`
- 临时 → `./临时/html-output/`
- 长期 → `./常驻文件/html/`
- 在项目外 → fallback 到 `./html-output/<date>/`

## 自定义

- **改 longform 集合**：编辑 `scripts/render.sh` 里的 `LONGFORM=(...)` 数组。
- **新增场景**：在 `references/scenario-map.md` 加一行，必要时在 `references/examples/` 加示例文件。
- **改提议话术**：编辑 `SKILL.md` 的 Layer 3 部分。
- **本会话临时关闭提议**：跟 agent 说"本会话别再建议 HTML 了"，它应该听话。

## 鸣谢

- `references/examples/` 下 20 个 HTML 文件来自 [ThariqS/html-effectiveness](https://github.com/ThariqS/html-effectiveness)（公开仓库）。所有原始示例和论点功劳归 [Thariq Shihipar](https://x.com/trq212)。
- 这个仓库把那 20 个示例 + 一套决策框架打包成可直接用的 Claude Code skill。

## License

MIT，见 [LICENSE](./LICENSE)。
