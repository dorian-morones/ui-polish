# Changelog

## 1.1.2

- Rule 10 (one skeleton) now says how to build one: the real screen's frames, a
  table's columns and a few rows, one skeleton shared with the page fallback,
  accessibility, and how to check that nothing moves.
- `references/search.md` has more words for loading states.

## 1.1.1

- `references/search.md` now lists words to look for instead of regular
  expressions, which the plugin directory reads as shell code.

## 1.1.0

- The plugin now lives in `plugins/ui-polish`, so installs no longer include the
  examples, evals and image sources. The install commands are the same.
- `scan.sh` is replaced by `references/search.md`, which holds the same patterns.
  It works without a shell.

## 1.0.0

First release as a plugin.

- 34 rules, split into reference files by topic: copy, visual, behavior, charts.
- `scan.sh`, which lists lines worth reading for most of the rules.
- Before and after examples, and an eval suite.
