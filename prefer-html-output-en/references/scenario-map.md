# Scenario Map

> The agent consults this table during Layer 2 scenario detection. After a match, the agent MUST `Read` the matching example file before generating HTML.

## Category 1 · Solution / design comparison
- **#01 exploration-code-approaches** — Three code implementations side-by-side | Form: column-based comparison cards
  - File: `references/examples/01-exploration-code-approaches.html`
  - Trigger keywords: compare approaches, A/B/C plans, implementation alternatives, multiple ways to do X
  - Why HTML wins: spatial parallelism makes differences obvious at a glance; three paragraphs of markdown become three walls of text
- **#02 exploration-visual-designs** — Multiple layout/palette directions side-by-side | Form: thumbnail grid
  - File: `references/examples/02-exploration-visual-designs.html`
  - Trigger keywords: design directions, UI style options, color schemes
  - Why HTML wins: lets the user *react* to designs instead of *imagining* them

## Category 2 · Implementation plan
- **#16 implementation-plan** — Timeline milestones + data-flow diagram + risk table | Form: multi-module composite page
  - File: `references/examples/16-implementation-plan.html`
  - Trigger keywords: implementation roadmap, milestones, timeline, risk register
  - Why HTML wins: composite view (time + risk + data flow) visible on one page

## Category 3 · Code review output
- **#03 code-review-pr** — Rendered diff + margin annotations + severity tags | Form: annotated diff
  - File: `references/examples/03-code-review-pr.html`
  - Trigger keywords: PR review, diff comments, code review report
  - Why HTML wins: spatial information (line numbers, comment anchors) is easier to scan than flat markdown
- **#17 pr-writeup** — Motivation + before/after + per-file narrative | Form: structured PR description
  - File: `references/examples/17-pr-writeup.html`
  - Trigger keywords: PR description, change writeup, before/after comparison
  - Why HTML wins: clear hierarchy lets reviewers jump to what they actually want to read

## Category 4 · Code understanding / architecture
- **#04 code-understanding** — Code logic annotations + cross-references | Form: annotated source
  - File: `references/examples/04-code-understanding.html`
  - Trigger keywords: explain this code, unfamiliar module walkthrough, code walk-through
  - Why HTML wins: interactive cross-references + visual emphasis are unavailable in markdown

## Category 5 · Design system / component showcase
- **#05 design-system** — Color / typography / spacing tokens rendered as copy-able swatches | Form: visualized token library
  - File: `references/examples/05-design-system.html`
  - Trigger keywords: color palette, design tokens, design system, type scale
  - Why HTML wins: rendered styles ARE the documentation; markdown can only describe
- **#06 component-variants** — All sizes / states / intents of a component on one sheet | Form: matrix grid
  - File: `references/examples/06-component-variants.html`
  - Trigger keywords: component states, button variants, UI states
  - Why HTML wins: one glance shows every variant

## Category 6 · Prototype / animation / interaction
- **#07 prototype-animation** — Isolated animations with duration / easing sliders | Form: interactive sandbox
  - File: `references/examples/07-prototype-animation.html`
  - Trigger keywords: animation effect, transitions, easing
  - Why HTML wins: motion has to be felt, not described — 5 seconds beats 500 words
- **#08 prototype-interaction** — 4-screen clickable mini-prototype | Form: mini prototype
  - File: `references/examples/08-prototype-interaction.html`
  - Trigger keywords: click flow, interaction draft, operation path
  - Why HTML wins: interaction quality has to be tested interactively

## Category 7 · Diagrams / flowcharts
- **#10 svg-illustrations** — Inline tweakable SVG diagrams | Form: blog-inline diagrams
  - File: `references/examples/10-svg-illustrations.html`
  - Trigger keywords: SVG diagram, technical illustration, concept visualization
  - Why HTML wins: agent gets a "real pen"; vector graphics can be pasted into final docs
- **#13 flowchart-diagram** — Flowchart with clickable expandable nodes | Form: interactive flowchart
  - File: `references/examples/13-flowchart-diagram.html`
  - Trigger keywords: deployment flow, decision tree, state machine, workflow
  - Why HTML wins: complex branching structures don't survive in markdown

## Category 8 · Presentation / report / explainer
- **#09 slide-deck** — Single-file slides with arrow-key navigation | Form: presentation
  - File: `references/examples/09-slide-deck.html`
  - Trigger keywords: slide deck, presentation, pitch, paged display
  - Why HTML wins: 20 lines of JS turns a doc into a deck
- **#11 status-report** — Weekly report: shipped / delayed / mini charts | Form: status cards
  - File: `references/examples/11-status-report.html`
  - Trigger keywords: weekly report, monthly report, status update, progress report
  - Why HTML wins: turns "docs people skim" into "docs people actually read"
- **#12 incident-report** — Minute-level timeline + log excerpts + follow-up checklist | Form: postmortem
  - File: `references/examples/12-incident-report.html`
  - Trigger keywords: postmortem, incident report, RCA, root cause analysis
  - Why HTML wins: timeline + color drastically improves readability
- **#14 research-feature-explainer** — Glance box + collapsible steps + tabbed code + glossary | Form: tutorial-style explainer
  - File: `references/examples/14-research-feature-explainer.html`
  - Trigger keywords: feature explainer, tutorial, how-to walkthrough
  - Why HTML wins: layered structure makes new topics navigable
- **#15 research-concept-explainer** — Live interactive demo + comparison table + hover glossary | Form: concept explorer
  - File: `references/examples/15-research-concept-explainer.html`
  - Trigger keywords: concept explainer, principle explanation, visual teaching
  - Why HTML wins: interactive exploration vs. markdown's linear dump

## Category 9 · Ad-hoc editors (rare)
- **#18 editor-triage-board** — Drag-and-drop board, exports to markdown | Form: mini tool
  - File: `references/examples/18-editor-triage-board.html`
  - Trigger keywords: triage board, ticket prioritization
  - Why HTML wins: an editor purpose-built for the task at hand
- **#19 editor-feature-flags** — Grouped toggles + dependency warnings + diff copy | Form: mini tool
  - File: `references/examples/19-editor-feature-flags.html`
  - Trigger keywords: feature flag editor, config toggles
  - Why HTML wins: interaction is faster than plain text
- **#20 editor-prompt-tuner** — Editable template with highlighted variable slots; three sample inputs re-render live | Form: mini tool
  - File: `references/examples/20-editor-prompt-tuner.html`
  - Trigger keywords: prompt tuning, template iteration
  - Why HTML wins: closes the iteration loop

## Scenario keyword → ID quick lookup

| Keyword | Example ID | scenario key (passed to render.sh) |
|---|---|---|
| compare approaches | 01 | comparison |
| design directions | 02 | comparison |
| implementation plan | 16 | implementation-plan |
| PR review / code review | 03 | pr-review |
| PR description / change writeup | 17 | pr-writeup |
| code walk-through | 04 | code-understanding |
| design system / palette | 05 | design-system |
| component states | 06 | component-variants |
| animation | 07 | prototype |
| interaction draft | 08 | prototype |
| SVG diagram | 10 | svg-illustration |
| flowchart / decision tree | 13 | flowchart |
| slide deck | 09 | slide-deck |
| weekly / monthly report | 11 | weekly-report |
| postmortem | 12 | incident-report |
| feature explainer | 14 | feature-explainer |
| concept explainer | 15 | concept-explainer |
| triage board | 18 | triage-board |
| feature flag | 19 | feature-flags |
| prompt tuning | 20 | prompt-tuner |
