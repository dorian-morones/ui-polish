# Search patterns

Regular expressions that find lines worth reading for most of the rules. They are
candidates, not verdicts: read each match in context before you call it a problem.

Search the project's own source with your search tool, one pattern at a time. Look
in `tsx`, `jsx`, `ts`, `js`, `vue`, `svelte`, `astro`, `html`, `css` and `scss`
files. Skip dependencies, build output, minified files and `.d.ts` files. If a
pattern has more than about 15 matches, read a sample and note the count.

Rules 5, 9, 18 and 26 need eyes, not search. Rule 5 has one pattern, for status
strings only.

**Rule 1.** Colored side borders

```text
border-(left|inline-start)(-width|-color)?:[^;]*([2-9]px|#|var|rgb)|border-l-([2-9]|\[|[a-z]+-[0-9])|border(Left|InlineStart)(Width|Color)?[=:]
```

**Rule 2.** Helper text to question

```text
(helper|help|hint|description|subtitle)(Text)?=|<(FormDescription|CardDescription|DialogDescription|HelperText|FieldDescription)
```

**Rule 3.** Dialogs (check whether one opens another)

```text
<(Dialog|Modal|AlertDialog|Drawer|Sheet)(\.Root)?[ >]|<dialog|showModal\(
```

**Rule 4.** Slogan-like copy and vague buttons

```text
>[[:space:]]*(Submit|OK|Ok|Confirm)[[:space:]]*<|[Uu]tilize|[Ii]nitiate |[Ll]et(’|'|&apos;|&#39;)s go|[Ss]upercharge|[Uu]nleash|[Ss]eamless|[Ee]ffortless|finally free|[Uu]nlock |[Gg]ame-chang|[Cc]utting-edge|[Ee]levate |[Rr]eimagined|[Gg]et started
```

**Rule 5.** Status strings joined with separators

```text
[A-Za-z0-9}] (·|•|&middot;|&bull;) [A-Za-z0-9{]
```

**Rule 6.** Badges (check whether every row has one)

```text
<(Badge|Tag|Chip|Pill|StatusBadge)s?[ >.]|class(Name)?="[^"]*(badge|pill|chip)
```

**Rule 7.** Raw images (check for reserved space)

```text
<img[ >]|<img$
```

**Rule 8.** Small row links and clickable divs

```text
>[[:space:]]*(View|Edit|Open|Details|View details|Read more)[[:space:]→]*<|<(div|li|tr)[^>]*onClick
```

**Rule 8.** Lists cut off or shown whole (check long ones)

```text
\.slice\(0,|[Ss]how (more|all)|[Ll]oad more
```

**Rule 10.** Loading and empty states

```text
<[A-Za-z.]*(Skeleton|Spinner|Loader|Suspense)|isLoading|animate-pulse|No [a-z]+ (yet|found)
```

**Rule 11.** Drawn images (check whether a photo belongs there)

```text
<(linearGradient|radialGradient)|(linear|radial|conic)-gradient\(|bg-(gradient-to|linear|radial|conic)-
```

**Rule 12.** Sparkle, magic and emoji icons

```text
[Ss]parkles?([^a-z]|$)|[Ww]and(2|Sparkles|Magic)|[Mm]agic-?[Ww]and|✨|🪄|🚀|🔥|💰|🎉|📈|📊|⚙️|💡|⚡|🎯|🔒|✅|⭐|👋
```

**Rule 13.** Date and number formatting (check for more than one style)

```text
toLocale(Date|Time)?String\(|toFixed\(|Intl\.(DateTime|Number)Format|(dayjs|moment|format)\([^)]*\)?.*(YYYY|yyyy|MMM)
```

**Rule 14.** Hard-coded hues (check that each one means something)

```text
(bg|text)-(red|orange|amber|yellow|lime|green|emerald|teal|cyan|sky|blue|indigo|violet|purple|fuchsia|pink|rose)-[0-9]|color(Scheme|Palette)=
```

**Rule 14.** Monospace, extra-heavy type (all caps: see 21)

```text
font-(mono|extrabold|black)([^a-z-]|$)|font-family:[^;]*mono|font-?[wW]eight[:=][^;,]*[89]00
```

**Rule 15.** Primary buttons (check for more than one per screen)

```text
variant="(primary|solid|default|contained|filled)"|class(Name)?="[^"]*(btn-primary|button-primary|bg-primary)
```

**Rule 16.** Borders (check for boxes inside boxes)

```text
border:[[:space:]]*[1-9]|class(Name)?="([^"]* )?border[ "]|borderWidth=
```

**Rule 17.** Page widths (check that sibling pages match)

```text
max-width:|max-w-|max(W|Width)[=:]
```

**Rule 19.** Glows, gradient text and grid backgrounds (gradients: see 11)

```text
background-clip:[[:space:]]*text|bg-clip-text|backgroundClip|blur-(2xl|3xl)|shadow-[a-z]+-[0-9]+/|drop-shadow-\[|bg-(grid|dot)|background-size:[^;]*px
```

**Rule 20.** Live dots (check each one against real data)

```text
animate-ping|[Pp]ulse|[Ll]ive-?[Dd]ot|>[[:space:]]*(Live|LIVE)[[:space:]]*<
```

**Rule 21.** Eyebrow labels

```text
[Ee]yebrow|[Kk]icker|[Oo]verline|text-transform:[[:space:]]*uppercase|class(Name)?="[^"]*uppercase
```

**Rule 22.** Inner scroll areas and hidden scrollbars

```text
overflow(-[xy])?:[[:space:]]*(auto|scroll)|overflow-([xy]-)?(auto|scroll)|scrollbar
```

**Rule 23.** Font sizes (count the different values)

```text
font-size:|fontSize[=:]|text-(xs|sm|base|lg|[2-9]?xl|\[[0-9])
```

**Rule 24.** Unusual characters

```text
¶|§|✦|—|&mdash;|&sect;|&para;
```

**Rule 25.** Numbers to trace to a source

```text
[0-9][0-9,.]*[KkMm]?\+|99\.[0-9]+%|[^0-9a-zA-Z][0-9]+x (faster|more|better)|[Hh]appy (customers|users)|[Tt]rusted by
```

**Rule 27.** Success toasts

```text
toast(\.success)?\(|toaster\.|[Ss]uccessfully|Success!
```

**Rule 28.** Vague errors

```text
[Ss]omething went wrong|[Oo]ops|[Tt]ry again later|[Aa]n error occurred
```

**Rule 29.** Arrows on buttons and links

```text
→|&rarr;|<(Fi|Lu|Hi)?Arrow(Up)?Right
```

**Rule 30.** Scroll reveals

```text
whileInView|IntersectionObserver|useInView|data-aos|animation-timeline|ScrollTrigger|[Ff]ade-?([Ii]n|[Uu]p)
```

**Rule 30.** Count-ups, hover growth and transition all

```text
[Cc]ount-?[Uu]p|[Aa]nimatedNumber|NumberFlow|hover:(scale|-translate)|whileHover|transition-all|transition:[[:space:]]*all
```

**Rule 31.** Numbered items (check that the order matters)

```text
["'>]0[1-9]["'<.]|padStart\(2
```

**Rule 32.** Corner radii (check nested ones)

```text
border-radius:|borderRadius[=:]|rounded-(sm|md|lg|[2-4]?xl|full|\[)
```

**Rule 33.** Charts (check titles, gridlines, legends and smoothing)

```text
<(Line|Bar|Area|Pie|Radar|Composed|Scatter)Chart|<(CartesianGrid|Legend)|type="(monotone|natural|basis)"|curve(Monotone|Natural|Basis|Cardinal)|tension:|([Ll]ine|[Bb]ar|[Pp]ie|[Aa]rea) chart
```

**Rule 34.** One-off spacing values

```text
(^|[^a-z])(-?[mp][trblxy]?|gap(-[xy])?|space-[xy])-\[[0-9]|(margin|padding|gap)(-[a-z]+)*:[^;]*[^0-9.]([1-9]|[1-9][0-9])*[13579]px
```
