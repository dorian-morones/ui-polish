---
name: ui-polish
description: Find and fix the patterns that make an interface look AI-generated - colored left borders, filler helper text, nested modals, slogan copy, decorative stats and filters, a badge on every row, layout shift, tiny click targets, invented layouts, mismatched loading states, drawn stand-in photos, sparkle and emoji icons, glows, gradients and grid backgrounds, fake live dots, invented numbers, eyebrow labels, needless toasts, vague errors, scroll fade-ins, AI words, decorative color, nested borders, competing primary buttons, cluttered charts, inconsistent components, type sizes, dates and numbers, and uneven spacing, widths, corners or alignment. Use when the user asks to polish, unslop, clean up, simplify or tighten a UI, says a screen looks AI-generated, generic, cluttered or templated, or wants a UI reviewed for these problems. Also use as a final pass after building a new screen. Not for choosing a visual identity from scratch.
---

# UI polish

Thirty-four checks for an existing screen, each with its fix. Most fixes remove
something. The aim is a screen where everything left helps someone do the task.

## How to run it

1. **Name the job.** For each screen, write one sentence: who uses it and what
   they came to do. Every later decision to keep or cut refers to this sentence.
2. **Look at it running.** Open the screen at desktop and phone width and take
   screenshots. Include the loading, empty and error states and any dialogs.
   If you cannot run it, say so and work from the code.
3. **Find candidates.** Search the source with the patterns in
   `references/search.md`. For one or two files, read them instead. Matches are
   lines worth reading, not verdicts, and search can't see rules 5, 9, 18 and 26.
4. **Read the rules, then audit.** The list below is a summary. The reference files
   hold how to spot each problem, how to fix it and what to leave alone. For a full
   pass, read `references/copy.md`, `references/visual.md` and
   `references/behavior.md`, plus `references/charts.md` if the screen has a chart.
   For a narrow request, read only the file that covers it. Never apply a rule from
   its one-line summary, because the exceptions are in the reference file. Record
   the rule, the file and line, and the fix. Skip rules that don't apply, and don't
   invent findings to fill the list. If the screen is already clean, say so and
   change nothing.
5. **Fix**, following "What to protect" and "What needs a yes first" below. If the
   user asked only for a review, stop after the audit.
6. **Critique and cut again.** Take new screenshots and repeat rule 5 once.
7. **Report** what was removed, what changed, and what you left alone and why.

Keep the project's own components, tokens and brand. This pass is not a redesign.

## The thirty-four rules

Three rules apply to every screen, so they are here in full. The rest are in the
reference files next to this one.

### 5. Critique it, then delete more

- **Spot it:** welcome lines, stat tiles nobody acts on, filters over a list short
  enough to read, and metadata that never changes a decision.
- **Fix:** for each element ask "what would the user do differently without
  this?" If the answer is nothing, it goes. Then do a second round, because the
  first one always leaves something.
- **Said twice:** when one fact appears in two places, such as a total in a tile
  and again in the chart title, keep the one closest to where it is used.
- **Status strings:** split up lines like "Live · v2.4 · Synced 2m ago". Keep the
  part someone acts on and drop the rest.

### 9. Study real apps

- **Spot it:** a common screen (checkout, inbox, settings, search) arranged in an
  order no established product uses, such as a total far from the pay button.
- **Fix:** look at three or more shipped products that solve the same problem.
  Note what they agree on: order, grouping, where the main action sits. Follow
  the shared structure, and keep the project's own look.
- **Be honest:** name the products you actually looked at. If you could not look,
  say the advice comes from general knowledge. Never claim a comparison you did
  not make.

### 26. Make it feel like one app

- **Spot it:** sibling screens with different title sizes, row heights, button
  shapes or wording ("Classes" but "My Profile", 18:00 but 6:00 PM). Or one
  screen that does the same job with a switch, a checkbox, a select and a custom
  toggle.
- **Fix:** put the screens side by side. Choose the version used most, or the one
  in the design system, and use that shared component everywhere. Delete the
  local copies. The same job gets the same control.
- **Leave:** real differences. A setting with four options is not a switch.

### Copy and content: `references/copy.md`

- **2.** Delete text that restates the title, label or button, and leaked design notes.
- **4.** Headings name the thing, buttons name the action, no slogans or AI words.
- **13.** One format per kind of date or number, from a shared formatter.
- **21.** No small label or pill above a heading.
- **24.** No decorative symbols, and no em dashes joining short phrases.
- **25.** Never invent a claim. List existing ones you can't verify, don't delete them.
- **28.** Errors say what happened and what to do next.
- **31.** Number only things that have an order.

### Visual style: `references/visual.md`

- **1.** No thick colored stripe on one side of cards, rows or callouts.
- **6.** Badge only the rows that need attention.
- **11.** No gradients or shapes standing in for a photo.
- **12.** No sparkle, wand or emoji icons.
- **14.** Color, monospace, all caps and heavy weights each need a meaning.
- **15.** One filled button per screen.
- **16.** No boxes inside boxes.
- **17.** Sibling pages share one width and left edge.
- **18.** Things that should line up do, to the pixel.
- **19.** No glows, gradient fills or grid backgrounds, unless they are the brand.
- **20.** A live dot needs live data.
- **22.** Inner scroll areas get a thin, stable scrollbar, or go away.
- **23.** About three font sizes per screen.
- **29.** No arrows on buttons.
- **32.** Inner radius is the outer radius minus the gap.
- **34.** One spacing scale, small gaps inside groups and larger ones between them.

### Behavior: `references/behavior.md`

- **3.** A dialog never opens another dialog.
- **7.** Nothing visible moves when content loads or on hover.
- **8.** The whole row is one real link, and long lists are cut with a real count.
- **10.** One skeleton, shaped like the content, replaced once.
- **27.** No toast for a change the user can already see.
- **30.** No scroll fade-ins, count-ups, hover growth or `transition: all`.

### Charts: `references/charts.md`

- **33.** Charts show the data: clear title, few gridlines, honest marks.

## What to protect

- **Controls and names.** Never drop a link, button, form label, `alt` text or
  `aria-label` as clutter. If a visible name goes, the control still needs an
  accessible one.
- **Real states.** Before removing a badge, dot or message, find what renders it.
  If a condition or live value controls it, it is information: restyle it, don't
  delete it. If it is hard-coded, it is decoration.
- **Text at its source.** Change wording where it is defined, such as the
  translation file or CMS, not where it is displayed. Update every language, or
  list the ones you couldn't. Check for tests that look for the old text.
- **Shared parts.** Before editing a shared component or token, find where else it
  is used. Check those screens, or make the change locally.
- **No leftovers.** After a deletion, remove the imports, props, styles, strings
  and data requests that only it used. Search first to confirm nothing else does.
  Then run the project's type check, lint and tests.

## What needs a yes first

Go ahead with visual and wording fixes. Ask before you:

- remove something that does a job, such as a filter, metric, column or setting,
  because someone may rely on it. List these with your reason and ask once.
- change the steps of a flow, for example turning dialogs into a page.
- replace a brand gradient, pattern or type scale used across the whole product.
- delete a claim you can't verify, such as a statistic, rating, testimonial or
  customer logo (rule 25).
- change legal, pricing, security or consent text.

## Report format

Open with one sentence on the biggest improvement. Then:

| Rule | Where | Problem | Fix |
|---|---|---|---|

Follow with **Needs your decision** and **Left alone**, leaving out either one if
it is empty.
