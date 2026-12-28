# Copy and content

Words, claims, dates and numbers. Rule numbers match the list in `SKILL.md`.

## 2. Delete extra text

- **Spot it:** a subtitle that restates the title, help text that restates the
  label ("Choose the account you would like to export from" under "Account"), or
  a note that explains what the button does.
- **Fix:** delete it. If the label is unclear without it, improve the label.
- **Design notes:** delete text that talks about the design instead of to the
  user, such as "A calm, focused space for your team" or "Mobile-first layout".
- **Leave:** what the control cannot show: limits, formats, cost, consequences,
  irreversible effects, and legal or accessibility text.

## 4. Write plain copy

- **Spot it:** headings that are slogans ("Your files, finally free", "Sleep well
  tonight"), buttons that are cheers ("Let's go!"), and AI words: seamlessly,
  effortless, unlock, supercharge, elevate, game-changing, cutting-edge. Also
  buttons that name no action (Submit, OK, Confirm) and internal or technical
  terms ("Unit-01", "Initiate retrieval").
- **Fix:** headings name the thing (Files, Storage, Backups). Buttons say what
  happens (Upload files). Use the same word for the same thing everywhere.
  Delete AI words instead of swapping in synonyms: "Supercharge your time off"
  becomes "Time off".
- **Buttons:** a verb and its object: Send invite, Create term, Archive class. The
  label should make sense without reading the rest of the screen.
- **Customer words:** use what a customer would say out loud. "Unit-01" becomes
  "Living room vacuum", "04:58" becomes "5 minutes left", and "Initiate
  retrieval" becomes "Send home". Keep expert terms if the users are experts.
- **Leave:** a marketing page's main headline can have a voice, but it must still
  say what the product is.

## 13. Write dates and numbers one way

- **Spot it:** "Jan 4, 2027", "01/05/27" and "Friday" in one column, or
  "USD 1,250.00" next to "980 dollars" and "1.4k".
- **Fix:** choose one format per kind of value and put it in a shared formatter
  built on the platform's own date and number formatting. In a column of
  numbers, right-align the values and the header, keep the same number of
  decimals, and set `font-variant-numeric: tabular-nums` so the digits line up.
- **Leave:** a deliberate difference by context, such as "Today, 9:12 AM" in an
  inbox or rounded values on a chart axis, if it is consistent there. Keep the
  user's locale.

## 21. No eyebrow labels

- **Spot it:** a small uppercase line or pill above a heading, such as "POTTERY,
  REIMAGINED" or "FEATURES".
- **Fix:** delete it. If it held a fact the reader needs, put that in the heading
  or the sentence below.
- **Leave:** a label that places the item, such as a breadcrumb or an article's
  category link.

## 24. Avoid unusual characters

- **Spot it:** symbols as decoration (¶, §, •, ✦), em dashes joining short
  phrases, trailing "..." for mood, and quotation marks around button names.
- **Fix:** delete the symbol. Use a comma or a full stop, or split the sentence.
  "We do — both ways" becomes "We do, both ways".
- **Leave:** what people wrote themselves, section signs in legal text, correct
  punctuation for the language, and an ellipsis for cut-off text.

## 25. Don't invent numbers

- **Spot it:** "10,000+ happy customers", "99.9% uptime", "10x faster" with no
  source. The same goes for made-up ratings, testimonials and customer logos.
- **Fix:** never write one yourself, and remove any you added. Leave claims that
  were already there in place, because the code rarely shows whether they are
  true. List each under "Needs your decision" with its file and line, and ask for
  a source or a yes to delete it.
- **Instead:** show the product doing its job. Never replace one unsupported
  number with another. Mark sample data as sample data.

## 28. Say what went wrong

- **Spot it:** "Oops! Something went wrong. Please try again later."
- **Fix:** say what happened and what to do next, and make the button do it: "Your
  card expired in November. Pay with another card." with a Change card button.
  Mark the field that caused it and keep what the user typed.
- **Watch:** map known error codes to messages. For unknown errors, say what
  failed and what is still safe ("Your order wasn't placed"). Don't guess at a
  cause, show raw errors, or reveal whether an account exists.

## 31. Number only real steps

- **Spot it:** 01, 02, 03 beside features or benefits that have no order.
- **Fix:** delete the numbers. Test it by swapping two items: if nothing breaks,
  they aren't steps.
- **Leave:** real sequences (pick a date, pack, we carry), rankings, and items
  people refer to by number. Use an `<ol>` for them.
