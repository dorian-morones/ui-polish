# UI Polish

Finds and fixes the patterns that make an interface look AI-generated. It has 34
rules, covering filler text, slogans, invented numbers, gradients, badges, layout
shift, loading states, vague errors, charts and spacing. Most of the fixes remove
something.

## Install

```
/plugin install ui-polish --marketplace dorian-morones/ui-polish
```

## Use

Ask in plain words:

- "Polish the billing page."
- "Review this dashboard for AI tells, but don't change anything."
- "This landing page looks templated. Clean it up."

Claude looks at the screen, reads the rules it needs, makes the fixes and reports
what changed.

## What it won't do

- It asks before removing anything that does a job, such as a filter or a column.
- Claims it can't verify stay in place and are listed for you to decide on.
- It keeps your components, colors and brand. It is not a redesign.
- If a screen is already clean, it says so and changes nothing.

The plugin contains instructions only. It has no scripts, hooks or servers.

Examples and tests are in the
[repository](https://github.com/dorian-morones/ui-polish).
