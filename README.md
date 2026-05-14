# prefer-html-output

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](./LICENSE)
[![Made for Claude Code](https://img.shields.io/badge/Made_for-Claude_Code-D97757?logo=anthropic&logoColor=white)](https://claude.com/claude-code)
[![Based on html-effectiveness](https://img.shields.io/badge/Based_on-html--effectiveness-2563EB)](https://github.com/ThariqS/html-effectiveness)
[![Languages](https://img.shields.io/badge/Lang-en_%2F_zh--CN-22C55E)](#)
[![GitHub stars](https://img.shields.io/github/stars/Wechat-ggGitHub/prefer-html-output-skill?style=flat&color=FACC15)](https://github.com/Wechat-ggGitHub/prefer-html-output-skill/stargazers)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-A78BFA.svg)](https://github.com/Wechat-ggGitHub/prefer-html-output-skill/pulls)

> A Claude Code skill that lets the agent decide when to render output as HTML instead of Markdown — based on [Thariq Shihipar's](https://x.com/trq212) [html-effectiveness](https://github.com/ThariqS/html-effectiveness) 20 examples.

**Languages**: [English](./README.md) · [简体中文](./README.zh-CN.md)

---

## Why this skill exists

Anthropic Claude Code's engineering lead Thariq Shihipar published [html-effectiveness](https://github.com/ThariqS/html-effectiveness) in May 2026 — 20 self-contained HTML files showing scenarios where HTML beats Markdown for LLM output. In a 20-way head-to-head comparison, HTML won 17.

The operational rule is: **HTML when the document has a human reader; Markdown when it'll be consumed by an automated pipeline or collaboratively edited.**

This skill packages that rule into something an agent can actually follow:

1. **Detects high-value scenarios** during reply generation (weekly reports, PR reviews, design comparisons, concept explainers, flowcharts, design systems, ...)
2. **Proposes the upgrade** with a one-sentence prompt referencing the matching example
3. **Generates the HTML** with the matching style, drops it in a sensible folder, and opens the browser

You stay in control — the skill never silently swaps formats.

## What's in this repo

```
prefer-html-output-skill/
├── prefer-html-output/        # 中文版 skill (Chinese)
│   ├── SKILL.md
│   ├── scripts/render.sh      # path routing into 文章/, 临时/, 常驻文件/
│   └── references/
│       ├── scenario-map.md
│       └── examples/01..20-*.html
└── prefer-html-output-en/     # English version
    ├── SKILL.md
    ├── scripts/render.sh      # path routing into articles/, temp/, permanent/
    └── references/
        ├── scenario-map.md
        └── examples/01..20-*.html
```

The two versions are independent and can coexist on the same machine.

## Install

Pick the language version you want. Standard install path is `~/.claude/skills/<skill-name>/`:

```bash
# English
git clone https://github.com/Wechat-ggGitHub/prefer-html-output-skill.git
cp -r prefer-html-output-skill/prefer-html-output-en ~/.claude/skills/

# Or Chinese
cp -r prefer-html-output-skill/prefer-html-output ~/.claude/skills/
```

Restart Claude Code (or open a new session). The skill will appear in the available-skills list.

## How it works

The agent runs three layers per reply:

| Layer | What it checks | Result |
|---|---|---|
| 1 · Hard exclusion | Short reply, code edit, pipeline output, explicit "markdown please"? | Skip silently |
| 2 · Scenario detection | Does the intent match one of the 9 high-value categories? | If yes → propose |
| 3 · Proposal | "This looks like a weekly report — render as HTML referencing #11 status-report?" | Wait for user consent |

On consent: the agent reads the matching example file (so the style doesn't drift), generates the HTML to `/tmp/`, then calls `scripts/render.sh` which routes the file to the right folder and opens the browser.

### The 9 categories (from `references/scenario-map.md`)

1. Solution / design comparison (examples 01, 02)
2. Implementation plan (16)
3. Code review output (03, 17)
4. Code understanding / architecture (04)
5. Design system / component showcase (05, 06)
6. Prototype / animation / interaction (07, 08)
7. Diagrams / flowcharts (10, 13)
8. Presentation / report / explainer (09, 11, 12, 14, 15)
9. Ad-hoc editors (18, 19, 20)

Open `references/examples/NN-*.html` in your browser to see what each looks like.

## render.sh

The path-routing script. Single point of decision for where HTML lands.

```
bash scripts/render.sh <html_file> [--scenario <key>] [--no-open] [--long-term]
```

| Flag | Effect |
|---|---|
| `<html_file>` | required, agent writes to `/tmp/` first |
| `--scenario <key>` | category key (see `references/scenario-map.md`) — drives the destination folder |
| `--no-open` | skip launching the browser (debug only) |
| `--long-term` | force destination into `permanent/html/` (overrides scenario routing) |

**English version routes**:
- 5 longform scenarios (`weekly-report`, `incident-report`, `concept-explainer`, `feature-explainer`, `slide-deck`) → `./articles/<YYYY-MM-DD>/`
- everything else → `./temp/html-output/`
- `--long-term` → `./permanent/html/`

**Chinese version routes** (CLAUDE.md-aware, only inside the `ClaudeCode/` project tree):
- longform → `./文章/<YYYY-MM-DD>/`
- temp → `./临时/html-output/`
- long-term → `./常驻文件/html/`
- outside the project → falls back to `./html-output/<date>/`

## Customization

- **Change the longform set**: edit the `LONGFORM=(...)` array in `scripts/render.sh`.
- **Add scenarios**: add a new row to `references/scenario-map.md` and (if needed) a new example file under `references/examples/`.
- **Tune the proposal phrasing**: edit Layer 3 in `SKILL.md`.
- **Disable proposals for a session**: tell the agent "stop proposing HTML for this session" — it should respect that.

## Credits

- The 20 example HTML files in `references/examples/` are taken from [ThariqS/html-effectiveness](https://github.com/ThariqS/html-effectiveness) (MIT-style public repo). All credit for the underlying examples and the original argument goes to [Thariq Shihipar](https://x.com/trq212).
- This repo packages those examples plus a decision framework into a Claude Code skill.

## License

MIT. See [LICENSE](./LICENSE).
