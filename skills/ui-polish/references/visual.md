# Visual style

Color, type, borders, icons, spacing and alignment. Rule numbers match the list in `SKILL.md`.

## 1. No colored left borders

- **Spot it:** cards, rows or callouts with a thick colored stripe on one side,
  often a different color per item with no stated meaning.
- **Fix:** delete the stripe. Let spacing and type separate the items. If the
  color carried real meaning, say it in words on the items that need it.
- **Leave:** a selected-tab or current-page marker, or a color the user chose,
  such as a calendar color.

## 6. Badges are for exceptions

- **Spot it:** a status pill on every row, most of them saying things are fine.
- **Fix:** badge only the rows that need attention (Delayed). Normal states
  become plain text, or nothing if the row already implies them ("Delivered
  Dec 18").
- **Leave:** a list whose purpose is comparing statuses. Use plain text there.

## 11. Don't draw photos

- **Spot it:** gradients, SVG landscapes or abstract shapes where a photo of a
  real place, product or person belongs.
- **Fix:** use the project's real images. If there are none, ask for them, or use
  licensed photos that match each item and list them as placeholders to replace.
  If no photo is coming, remove the image slot.
- **Leave:** illustration that is part of the brand, icons, charts, and initials
  as an avatar fallback.
- **Be honest:** never pass off a stock or generated photo as the actual item,
  customer or team member.

## 12. No sparkle or emoji icons

- **Spot it:** a sparkle or magic wand on AI features, often on several buttons
  at once. Or emoji used as icons in menus, headings and lists.
- **Fix:** for sparkles, delete the icon and let the verb do the work: Summarize, Improve,
  Shorten. If an icon is needed, pick one that shows the action.
  Replace emoji with icons from the project's one icon set, all the same size,
  stroke and color, or with nothing.
- **Leave:** emoji that people type or pick, such as reactions and messages.
- **Watch:** if the icon was the only sign that content is AI-generated, say so
  in words. An icon-only button needs a new icon or a visible label.

## 14. Use color only for meaning

- **Spot it:** a different color for each icon tile, label or tag, where nobody
  could say what the colors stand for.
- **Fix:** make everything neutral, then add color back only where it says
  something: needs attention, error, selected, link, main action. In a list of
  plants, only "Water today" keeps its color.
- **Type styles too:** monospace, all caps and extra-heavy weights need a reason.
  Keep monospace for code, IDs and keys. Set labels in sentence case, and use the
  project's normal heading weight instead of 800 or 900.
- **Leave:** the brand color used consistently, chart series, and colors the user
  chose. Color must not be the only signal, so keep the words too.

## 15. One primary button

- **Spot it:** several filled buttons on one screen, such as Edit, Download,
  Duplicate and Send invoice all in solid black.
- **Fix:** use the sentence from step 1 to pick the one action people came for.
  It keeps the filled style. The rest become secondary or plain.
- **Leave:** an open dialog has its own primary button. A screen with no main
  action needs none.

## 16. Use fewer borders

- **Spot it:** boxes inside boxes: a bordered card holding bordered sections
  holding bordered rows holding bordered values.
- **Fix:** remove borders from the inside out. Group with a heading and space,
  and align labels left and values right. Keep at most one container edge, plus
  thin dividers where rows are hard to follow without them.
- **Leave:** borders on inputs and other controls, and focus rings.

## 17. Keep every page the same width

- **Spot it:** the content edges move when switching between tabs or sibling
  pages, because each one sets its own `max-width` or padding.
- **Fix:** set the width and side padding once, in the shared layout or page
  shell, and delete the per-page values. If long text needs a shorter line, limit
  the text block inside the shell and keep its left edge in place.
- **Leave:** a page type that needs a different width, such as an editor, a map,
  or sign-in. Use one named variant for it, not a one-off number.
- **Check:** click through the sibling pages. The left edge must not move, and
  neither may the page when a scrollbar appears (`scrollbar-gutter: stable`).

## 18. Align everything exactly

- **Spot it:** headings, labels, fields and buttons that start a few pixels apart,
  or inputs in one form with different widths or heights.
- **Fix:** give them one shared left edge and one control height. Fix the parent's
  padding, grid or gap, and delete the one-off margins that caused the drift.
  Don't add a nudge to cancel another nudge.
- **Check:** compare `getBoundingClientRect().left` for items that should line up.
  Optical adjustments, such as an icon centered by eye, are fine if deliberate.

## 19. No glows, gradients or grid backgrounds

- **Spot it:** purple-to-pink fills, gradient text, colored blurred shadows, and
  faint grid or dot patterns behind a hero.
- **Fix:** use a flat color from the project's tokens and plain text color. Delete
  the pattern. If the section then looks empty, fix its content or spacing.
- **Leave:** a gradient that is part of the established brand, a scrim that keeps
  text readable over a photo, and grids that do a job, as in a chart or canvas.

## 20. No fake live dots

- **Spot it:** a pulsing green dot next to something that isn't live, such as a
  meeting scheduled for tomorrow or a "Live" pill on a page title.
- **Fix:** show it only when real data says something is happening now, and only
  on that item. Pair it with words ("Started 4 minutes ago").
- **Watch:** the dot must go away when the state ends. Stop the pulse under
  `prefers-reduced-motion`.

## 22. Fix the scrollbar

- **Spot it:** a wide default scrollbar inside a card or panel, or content that
  jumps sideways when a scrollbar appears.
- **Fix:** on inner scroll areas set `scrollbar-width: thin`, a `scrollbar-color`
  from the tokens, and `scrollbar-gutter: stable`. Remove scroll areas nobody
  needs, so the page scrolls instead.
- **Watch:** don't hide the scrollbar where it is the only sign of more content.
  Keep the thumb easy to see.
- **Check:** macOS often hides scrollbars. Set them to always show, then look.

## 23. Use fewer font sizes

- **Spot it:** nearly every line has its own size, with differences too small to
  mean anything.
- **Fix:** list the sizes on the screen and reduce them to about three: title,
  body, secondary. Use weight and color for the rest, and take the sizes from the
  project's type scale. Round tiny text up, not down.
- **Leave:** one deliberately large item, such as a price or a hero headline.

## 29. No arrows on buttons

- **Spot it:** "Book now →", "Get a quote →" on every button.
- **Fix:** delete the arrow. If the control only goes to another place, consider
  making it a link.
- **Leave:** chevrons on rows that open a page, back and next controls, menu
  carets, and ↗ on links that leave the site.

## 32. Match nested corners

- **Spot it:** a sharp image inside a rounded card, or buttons side by side with
  different corner shapes.
- **Fix:** inner radius = outer radius minus the gap between the edges, never
  below 0. A 24px card with 12px padding holds 12px corners. Derive it with
  `calc()` from tokens. Neighbors at the same depth share one radius.
- **Leave:** elements far from the corner, which use the normal radius, and shapes
  that are round on purpose, such as avatars.

## 34. Space things by how they belong

- **Spot it:** the same gap everywhere, a heading as close to the section above as
  to its own content, or one-off values such as 13px and 22px.
- **Fix:** use the project's spacing scale. If it has none, use steps such as 4, 8,
  12, 16, 24, 32 and 48. Put small gaps inside a group and clearly larger ones
  between groups: label to field 8, field to field 16, section to section 32.
- **Prefer:** `gap` on the parent over margins on each child.
- **Leave:** 1px borders, optical adjustments, and dense tables that are
  consistent with themselves.
- **Check:** blur the screenshot or squint. The groups should still be clear.
