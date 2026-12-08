# Session 1 - CSS layout + type system

v1 locked 2026-12-08. Artifacts: `preview/pricing-card.html`,
`preview/grow-card.png`. Grades: `LEARNING.md`. Holes: H-1 (shrink
weights), H-2 (main vs cross axis), H-3 (auto margins).

## Questions

Q1. Grid, 700px container, 8px gap, 2 items, `repeat(auto-fill/auto-fit,
minmax(220px, 1fr))` - what are the column tracks in each case?

Q2. Card inner 218px, column: `.features { flex: 1 1 0% }` with 200px of
content, `.cta { flex: 0 1 48px }`. There is 30px of overflow - which item
pays it, and why not the feature list? (hole H-1)

Q3. Same card, 10px left over: which item receives it when
`.features { flex-grow: 1 }`, and why? (artifact `preview/grow-card.png`)

Q4. Nobody has `flex-grow`: which property places the leftover 10px, and
what is its default? (hole H-2)

Q5. `.cta { margin-top: auto }`: what happens, and how much is left for
`justify-content`? (hole H-3)

## Answers

A1. `auto-fill` keeps empty tracks: 3 tracks of 228px (2 items at 228px).
`auto-fit` collapses the empty track: 2 tracks of 346px. Formula
`(700 - 2*8) / n`: n=3 -> 228, n=2 -> 346.

A2. The CTA pays all 30px. Shrink weight = `flex-shrink x flex-basis`:
features = 1 x 0% = 0, CTA = 1 x 48px = 48. The feature list has zero
weight, so the CTA absorbs the whole deficit - its box measures 19px,
clamped at min-content.

A3. The feature list only: grow weight is the grow factor alone (1 vs 0) -
unlike shrink, base size is not multiplied in. List 200 -> 210px,
CTA stays 48px.

A4. `justify-content`, default `flex-start`: it distributes free space
along the main axis, so the 10px stays after the items (at the bottom of
a column). Leftover space is never discarded.

A5. The CTA is pushed to the bottom and `justify-content` gets 0px:
auto margins absorb the available space first (the same mechanism that
centers a block with `margin: 0 auto`).
