# grid-1

Front: Two 700px galleries, 8px gap, 2 items each:

- `.a { grid-template-columns: repeat(auto-fill, minmax(200px, 1fr)); }`
- `.b { grid-template-columns: repeat(auto-fit,  minmax(200px, 1fr)); }`

Which gallery's items are wider, and what are the widths?

Back: `.b`. `auto-fill` keeps the empty third track - tracks `228px 228px
228px`, items 228px. `auto-fit` collapses it - tracks `346px 346px 0px`,
items 346px.

Track width = (W - (n - 1)g) / n: n = 3 -> (700 - 16)/3 = 228; n = 2 ->
(700 - 8)/2 = 346.

Source: session 1, grid-1, computed `gridTemplateColumns` in Chrome.
