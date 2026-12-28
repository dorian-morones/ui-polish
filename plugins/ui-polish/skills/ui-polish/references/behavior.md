# Behavior

Dialogs, rows, loading, feedback and motion. Rule numbers match the list in `SKILL.md`.

## 3. Never nest modals

- **Spot it:** a dialog that opens another dialog, including a "Discard?"
  confirmation on top of a form dialog.
- **Fix:** do the sub-task in place. "Add guests" becomes a field with
  suggestions inside the first dialog. If the sub-task is large, make the whole
  flow a page. Replace discard confirmations with a saved draft or undo.
- **Leave:** menus, selects, date pickers and suggestion lists. They are popovers.

## 7. No layout shift

- **Spot it:** content that jumps when an image, font, banner or async block
  arrives, so a button moves as someone goes to press it.
- **Fix:** reserve the space: `width` and `height` or `aspect-ratio` on media, a
  fixed minimum height for async blocks, and a font fallback with matched
  metrics. Overlay late banners and error messages, or keep a slot for them.
- **Hover:** a hover or selected state must not change an element's size, border
  width or font weight, because its neighbors move. Change the color instead.
- **Check:** throttle the network and reload. Nothing already visible may move.

## 8. Make the full row clickable

- **Spot it:** a list row whose only target is a small "View" or "Edit" link, or
  just the title.
- **Fix:** make the row one link to its detail page, with hover and focus styles
  and a chevron if it helps. Use a real `<a>`: wrap the row, or stretch the title
  link over it with an absolutely positioned pseudo-element that fills the row. Don't put `onClick` on a `div`.
- **Hover:** tint the whole row, not just the title or chevron, with a quiet
  neutral background. Let it extend a little past the text so the text keeps its
  alignment. Give keyboard focus an equally clear style. Rows that do nothing
  when clicked get no highlight.
- **Long lists:** on an overview, show the first ten or so and a "Show all 48"
  control with the real count. A page whose job is the list uses the project's
  own paging, search or infinite scroll.
- **Watch:** other buttons in the row must stay above the stretched link and work
  on their own. Never put a link or button inside another link.

## 10. Use one skeleton

- **Spot it:** several loading states in a row, such as a card grid, then "No
  messages yet", then grey bars, then the list. Skeletons that don't match what
  replaces them are the same problem.
- **Also:** one grey block standing in for a whole view, or a page fallback that
  differs from the view's own loading state.
- **Fix:** one skeleton, shaped like the final content, that is replaced once.
  Load the screen's data behind one boundary instead of one per component. Show
  the empty state only after loading has finished and returned nothing.
- **Shape:** build it from the same frames as the real screen. A table gets its
  header, its real columns and a few rows, six to eight, with the avatars, second
  lines and buttons they hold. Tiles, tabs, cards and fields keep their real
  sizes and grid. Give text bars the full line height of the text they replace.
- **Share it:** the page fallback and the view use the same skeleton, built from
  shared pieces, and it changes together with the view's layout.
- **Accessibility:** hide the shapes from screen readers and announce "Loading"
  once. Stop the pulse for people who prefer reduced motion.
- **Leave:** short waits inside a button or a single field, and lengths you can't
  know in advance. Guess a typical number of rows.
- **Check:** slow the API down and compare positions before and after. Nothing
  above the part whose length varies may move.

## 27. No toast for the obvious

- **Spot it:** "Success! Setting updated successfully" after flipping a switch
  that already shows its new state.
- **Fix:** delete the toast and let the change itself be the feedback.
- **Leave:** results the user can't see: something sent, a background job that
  finished, an undo. Always report failures, next to the control, and put the
  control back to its real state.
- **Watch:** custom controls must still tell screen readers their new state.

## 30. Stop fading everything in

- **Spot it:** sections that start invisible and fade or slide in on scroll, so
  fast scrolling shows a blank page.
- **Fix:** delete the scroll reveals. Content is visible from the first paint.
- **Other decoration:** also delete numbers that count up from zero, cards that
  grow or lift on hover, and `transition: all`. Name the properties that change,
  such as `transition: background-color 150ms`.
- **Leave:** motion that explains a change, such as a dialog opening or an item
  moving, kept short and turned off under `prefers-reduced-motion`.
- **Check:** jump to the bottom of the page, and load it with JavaScript off if it
  is server-rendered. Nothing may be blank.
