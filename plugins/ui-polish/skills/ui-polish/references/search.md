# What to search for

Words that lead to lines worth reading, for most of the rules. A match is a
candidate, not a verdict: read it in context before you call it a problem.

Search the project's own component, page and style files with your search tool.
Skip dependencies, build output and minified files. If a word has more than about
15 matches, read a sample and note the count. Names differ between projects, so
also search for whatever this project calls the same thing.

Rules 5, 9, 18 and 26 need eyes, not search. Rule 5 has one entry, for status
strings only.

## Copy and content

- **2. Extra text:** props and components named `description`, `subtitle`,
  `helperText`, `hint` or `caption`.
- **4. Slogans and vague buttons:** `supercharge`, `unlock`, `unleash`, `elevate`,
  `seamless`, `effortless`, `reimagined`, `game-changing`, `cutting-edge`,
  `utilize`, `initiate`, `get started`, `let's go`. Buttons that only say
  `Submit`, `OK` or `Confirm`.
- **5. Status strings:** a middle dot or bullet between short words.
- **13. Dates and numbers:** `toLocaleString`, `toLocaleDateString`, `toFixed`,
  `DateTimeFormat`, `NumberFormat`, and date patterns such as `YYYY` or `MMM`.
  Check for more than one style.
- **21. Eyebrow labels:** `eyebrow`, `kicker`, `overline`, `uppercase`.
- **24. Unusual characters:** em dashes, section signs, pilcrows, decorative stars.
- **25. Claims:** `trusted by`, `happy customers`, `loved by`, `uptime`, `faster`,
  and numbers followed by a plus sign.
- **28. Vague errors:** `something went wrong`, `oops`, `try again later`,
  `an error occurred`.
- **31. Decorative numbers:** `01`, `02` and `03` as text, and numbers padded to
  two digits.

## Visual style

- **1. Side stripes:** `border-left`, `borderLeft`, `border-l`, and
  `border-inline-start` with a width or a color.
- **6. Badges:** `Badge`, `Tag`, `Chip`, `Pill`. Check whether every row has one.
- **11. Drawn images:** `gradient` in backgrounds and in SVG. Check whether a
  photo belongs there.
- **12. Sparkle and emoji icons:** `sparkle`, `wand`, `magic`, and emoji in
  headings, menus and lists.
- **14. Color and type without meaning:** color names with a number, such as
  `purple-500`. Also `mono`, `extrabold`, `black`, and weights of 800 or 900.
- **15. Primary buttons:** `primary`, `contained` and `filled` variants. Check for
  more than one per screen.
- **16. Borders:** `border`. Check for boxes inside boxes.
- **17. Page widths:** `max-width`, `maxWidth`, `max-w`. Check that sibling pages
  match.
- **19. Glows and patterns:** `background-clip`, `bg-clip-text`, `blur`, colored
  shadows, and `background-size` with a small tile.
- **20. Live dots:** `ping`, `pulse`, `live`. Trace each one to real data.
- **22. Inner scroll areas:** `overflow` with `auto` or `scroll`, and `scrollbar`.
- **23. Font sizes:** `font-size`, `fontSize`, and size classes such as `text-sm`.
  Count the different values.
- **29. Arrows:** right arrow characters, and icons such as `ArrowRight`.
- **32. Corners:** `border-radius`, `borderRadius`, `rounded`. Check nested ones.
- **34. Spacing:** odd pixel values in `margin`, `padding` and `gap`, and one-off
  values in square brackets.

## Behavior

- **3. Dialogs:** `Dialog`, `Modal`, `Drawer`, `Sheet`, `showModal`. Check whether
  one opens another.
- **7. Images without reserved space:** `img` tags with no width and height.
- **8. Rows and lists:** links that only say `View`, `Edit`, `Open` or `Details`,
  and `onClick` on a `div`, `li` or `tr`. For long lists, `slice`, `show more` and
  `load more`.
- **10. Loading states:** `Skeleton`, `Spinner`, `Loader`, `Suspense`, `isLoading`,
  `isPending`, `aria-busy`, `animate-pulse`, `shimmer`, and empty messages such as
  `No results`. The same fixed-height grey block on many views is the usual sign.
- **27. Success toasts:** `toast`, `toaster`, `successfully`.
- **30. Decorative motion:** `whileInView`, `useInView`, `IntersectionObserver`,
  `ScrollTrigger`, `fadeIn`, `fadeUp`, `countUp`, `whileHover`, `hover:scale`,
  `transition-all`, and `transition` set to `all`.

## Charts

- **33. Charts:** `LineChart`, `BarChart`, `AreaChart`, `PieChart`,
  `CartesianGrid`, `Legend`, and curve types such as `monotone` or `natural`. Also
  titles that end in the word chart.
