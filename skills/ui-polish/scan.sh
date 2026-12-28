#!/usr/bin/env bash
# Print lines worth reading for the ui-polish rules. These are candidates, not
# verdicts: read each one in context. Changes nothing.
#
#   bash scan.sh [source dir]    (default: .)
set -euo pipefail

root="${1:-.}"
[ -d "$root" ] || { echo "Not a directory: $root" >&2; exit 1; }
max=15

scan() { # title, pattern
  local hits count
  hits="$(grep -rnEI "$2" "$root" \
    --include='*.tsx' --include='*.jsx' --include='*.ts' --include='*.js' \
    --include='*.vue' --include='*.svelte' --include='*.astro' --include='*.html' \
    --include='*.css' --include='*.scss' \
    --exclude-dir=node_modules --exclude-dir=.git --exclude-dir=.next \
    --exclude-dir=dist --exclude-dir=build --exclude-dir=coverage \
    --exclude='*.min.*' --exclude='*.d.ts' || true)"
  printf '\n## %s\n' "$1"
  if [ -z "$hits" ]; then echo "no candidates"; return; fi
  count="$(printf '%s\n' "$hits" | wc -l | tr -d ' ')"
  printf '%s\n' "$hits" | awk -v m="$max" 'NR <= m { print substr($0, 1, 180) }'
  if [ "$count" -gt "$max" ]; then echo "... and $((count - max)) more"; fi
}

scan "1  Colored side borders" \
  'border-(left|inline-start)(-width|-color)?:[^;]*([2-9]px|#|var|rgb)|border-l-([2-9]|\[|[a-z]+-[0-9])|border(Left|InlineStart)(Width|Color)?[=:]'
scan "2  Helper text to question" \
  '(helper|help|hint|description|subtitle)(Text)?=|<(FormDescription|CardDescription|DialogDescription|HelperText|FieldDescription)'
scan "3  Dialogs (check whether one opens another)" \
  '<(Dialog|Modal|AlertDialog|Drawer|Sheet)(\.Root)?[ >]|<dialog|showModal\('
scan "4  Slogan-like copy and vague buttons" \
  ">[[:space:]]*(Submit|OK|Ok|Confirm)[[:space:]]*<|[Uu]tilize|[Ii]nitiate |[Ll]et(’|'|&apos;|&#39;)s go|[Ss]upercharge|[Uu]nleash|[Ss]eamless|[Ee]ffortless|finally free|[Uu]nlock |[Gg]ame-chang|[Cc]utting-edge|[Ee]levate |[Rr]eimagined|[Gg]et started"
scan "5  Status strings joined with separators" \
  '[A-Za-z0-9}] (·|•|&middot;|&bull;) [A-Za-z0-9{]'
scan "6  Badges (check whether every row has one)" \
  '<(Badge|Tag|Chip|Pill|StatusBadge)s?[ >.]|class(Name)?="[^"]*(badge|pill|chip)'
scan "7  Raw images (check for reserved space)" \
  '<img[ >]|<img$'
scan "8  Small row links and clickable divs" \
  '>[[:space:]]*(View|Edit|Open|Details|View details|Read more)[[:space:]→]*<|<(div|li|tr)[^>]*onClick'
scan "8  Lists cut off or shown whole (check long ones)" \
  '\.slice\(0,|[Ss]how (more|all)|[Ll]oad more'
scan "10 Loading and empty states" \
  '<[A-Za-z.]*(Skeleton|Spinner|Loader|Suspense)|isLoading|animate-pulse|No [a-z]+ (yet|found)'
scan "11 Drawn images (check whether a photo belongs there)" \
  '<(linearGradient|radialGradient)|(linear|radial|conic)-gradient\(|bg-(gradient-to|linear|radial|conic)-'
scan "12 Sparkle, magic and emoji icons" \
  '[Ss]parkles?([^a-z]|$)|[Ww]and(2|Sparkles|Magic)|[Mm]agic-?[Ww]and|✨|🪄|🚀|🔥|💰|🎉|📈|📊|⚙️|💡|⚡|🎯|🔒|✅|⭐|👋'
scan "13 Date and number formatting (check for more than one style)" \
  'toLocale(Date|Time)?String\(|toFixed\(|Intl\.(DateTime|Number)Format|(dayjs|moment|format)\([^)]*\)?.*(YYYY|yyyy|MMM)'
scan "14 Hard-coded hues (check that each one means something)" \
  '(bg|text)-(red|orange|amber|yellow|lime|green|emerald|teal|cyan|sky|blue|indigo|violet|purple|fuchsia|pink|rose)-[0-9]|color(Scheme|Palette)='
scan "14 Monospace, extra-heavy type (all caps: see 21)" \
  'font-(mono|extrabold|black)([^a-z-]|$)|font-family:[^;]*mono|font-?[wW]eight[:=][^;,]*[89]00'
scan "15 Primary buttons (check for more than one per screen)" \
  'variant="(primary|solid|default|contained|filled)"|class(Name)?="[^"]*(btn-primary|button-primary|bg-primary)'
scan "16 Borders (check for boxes inside boxes)" \
  'border:[[:space:]]*[1-9]|class(Name)?="([^"]* )?border[ "]|borderWidth='
scan "17 Page widths (check that sibling pages match)" \
  'max-width:|max-w-|max(W|Width)[=:]'
scan "19 Glows, gradient text and grid backgrounds (gradients: see 11)" \
  'background-clip:[[:space:]]*text|bg-clip-text|backgroundClip|blur-(2xl|3xl)|shadow-[a-z]+-[0-9]+/|drop-shadow-\[|bg-(grid|dot)|background-size:[^;]*px'
scan "20 Live dots (check each one against real data)" \
  'animate-ping|[Pp]ulse|[Ll]ive-?[Dd]ot|>[[:space:]]*(Live|LIVE)[[:space:]]*<'
scan "21 Eyebrow labels" \
  '[Ee]yebrow|[Kk]icker|[Oo]verline|text-transform:[[:space:]]*uppercase|class(Name)?="[^"]*uppercase'
scan "22 Inner scroll areas and hidden scrollbars" \
  'overflow(-[xy])?:[[:space:]]*(auto|scroll)|overflow-([xy]-)?(auto|scroll)|scrollbar'
scan "23 Font sizes (count the different values)" \
  'font-size:|fontSize[=:]|text-(xs|sm|base|lg|[2-9]?xl|\[[0-9])'
scan "24 Unusual characters" \
  '¶|§|✦|—|&mdash;|&sect;|&para;'
scan "25 Numbers to trace to a source" \
  '[0-9][0-9,.]*[KkMm]?\+|99\.[0-9]+%|[^0-9a-zA-Z][0-9]+x (faster|more|better)|[Hh]appy (customers|users)|[Tt]rusted by'
scan "27 Success toasts" \
  'toast(\.success)?\(|toaster\.|[Ss]uccessfully|Success!'
scan "28 Vague errors" \
  '[Ss]omething went wrong|[Oo]ops|[Tt]ry again later|[Aa]n error occurred'
scan "29 Arrows on buttons and links" \
  '→|&rarr;|<(Fi|Lu|Hi)?Arrow(Up)?Right'
scan "30 Scroll reveals" \
  'whileInView|IntersectionObserver|useInView|data-aos|animation-timeline|ScrollTrigger|[Ff]ade-?([Ii]n|[Uu]p)'
scan "30 Count-ups, hover growth and transition all" \
  '[Cc]ount-?[Uu]p|[Aa]nimatedNumber|NumberFlow|hover:(scale|-translate)|whileHover|transition-all|transition:[[:space:]]*all'
scan "31 Numbered items (check that the order matters)" \
  '["'"'"'>]0[1-9]["'"'"'<.]|padStart\(2'
scan "32 Corner radii (check nested ones)" \
  'border-radius:|borderRadius[=:]|rounded-(sm|md|lg|[2-4]?xl|full|\[)'

scan "33 Charts (check titles, gridlines, legends and smoothing)" \
  '<(Line|Bar|Area|Pie|Radar|Composed|Scatter)Chart|<(CartesianGrid|Legend)|type="(monotone|natural|basis)"|curve(Monotone|Natural|Basis|Cardinal)|tension:|([Ll]ine|[Bb]ar|[Pp]ie|[Aa]rea) chart'
scan "34 One-off spacing values" \
  '(^|[^a-z])(-?[mp][trblxy]?|gap(-[xy])?|space-[xy])-\[[0-9]|(margin|padding|gap)(-[a-z]+)*:[^;]*[^0-9.]([1-9]|[1-9][0-9])*[13579]px'

printf '\nRules 5 (delete more), 9 (study real apps), 18 (alignment) and 26 (one app) need eyes, not grep.\n'
