# UI Polish

![An orders screen with emoji, gradients and badges, next to the same screen after a polish pass](assets/banner.png)

A Claude Code plugin that finds and fixes the patterns that make an interface
look AI-generated. It has 34 rules, and most of the fixes remove something.

## Install

```
/plugin marketplace add dorian-morones/ui-polish
/plugin install ui-polish@ui-polish
```

## Use

Ask in plain words:

- "Polish the billing page."
- "Review this dashboard for AI tells, but don't change anything."
- "This landing page looks templated. Clean it up."

Or run `/ui-polish:ui-polish`.

Claude looks at the screen, reads the rules it needs, makes the fixes and reports
what changed. It asks before removing anything that does a job, such as a filter
or a column. Claims it can't verify stay in place and are listed for you.

## What it checks

| File | Covers |
|---|---|
| [`SKILL.md`](plugins/ui-polish/skills/ui-polish/SKILL.md) | Workflow, what to protect, and the rules for every screen |
| [`copy.md`](plugins/ui-polish/skills/ui-polish/references/copy.md) | Filler text, slogans, claims, errors, dates and numbers |
| [`visual.md`](plugins/ui-polish/skills/ui-polish/references/visual.md) | Color, type, borders, icons, spacing and alignment |
| [`behavior.md`](plugins/ui-polish/skills/ui-polish/references/behavior.md) | Dialogs, rows, loading, toasts and motion |
| [`charts.md`](plugins/ui-polish/skills/ui-polish/references/charts.md) | Titles, gridlines, legends and honest marks |
| [`search.md`](plugins/ui-polish/skills/ui-polish/references/search.md) | Search patterns that find lines worth reading |

## Examples

[`examples/`](examples) has a dashboard, a landing page and a settings form, each
before and after. Open the HTML files in a browser.

## Evals

```
claude plugin eval . --scaffold --allow-tools Edit Write
```

This runs Claude on your own account. Add `--runs 1 --ablation none` for a quick
pass. Each case builds a small screen and checks what Claude did with it.

## License

[MIT](LICENSE)
