# Reading - the queue ledger

Append-only. One line per event, never edit a line; every line keeps its date,
session and conditions (hole refs, why) - context is never stripped when
appending:

- `YYYY-MM-DD add [tag] <item> - why (session N, hole H-n)`
- `YYYY-MM-DD read <item>`

Unread = an `add` with no matching `read` below it (grep the item). Tags:
[quick] skim, [working] practice, [staff] deep/advanced.

2026-12-10 add [staff] react.dev TypeScript guide (react.dev/learn/typescript) - typed props, children, generics; read beside the useReducer section (session 2)
2026-12-10 add [working] TS Handbook "Object Types" + "Generics" (typescriptlang.org/docs/handbook) - the chapters behind H-4/H-5 (session 2)
2026-12-10 add [working] TS Handbook "Unions and Intersections" - excess property checks; then rewrite the `?: never` union from memory (session 2, H-4)
2026-12-10 add [working] Total TypeScript beginner exercises 6-8 (totaltypescript.com) - generic inference drills (session 2, H-5)
2026-12-10 add [staff] web.dev "High-performance animations" - compositor-only properties; the transform/opacity section (session 3)
2026-12-10 add [working] MDN "Using CSS transitions" - the transition model: retargeting on interruption, transition events (session 3, H-7)
2026-12-10 add [quick] the double-rAF mount pattern - why a style flush precedes adding the class (session 3, H-6)
2026-12-10 add [working] MDN "@keyframes" + "animation-fill-mode" - the animation side of the from/interruption contrast (session 3, H-6, H-7)
2026-12-10 add [working] MDN "Controlling ratios of flex items along the main axis" - the shrink x basis arithmetic behind H-1; redo the 240px example from memory (session 4, H-1)
2026-12-10 add [working] Refactoring UI (refactoringui.com) - hierarchy, spacing, color for marketing surfaces; read "Hierarchy is everything" first (session 4)
2026-12-10 add [staff] Atomic Design (atomicdesign.bradfrost.com) - tokens to components; chapters 2-3 only, mapped to today's three token layers (session 4)
2026-12-10 add [quick] Compare the hero of linear.app and stripe.com - count the primary CTAs on each; note what gets demoted (session 4)

## Links - every item above, in order (2026-12-11)

1. react.dev TypeScript guide - https://react.dev/learn/typescript
2. TS Handbook "Object Types" - https://www.typescriptlang.org/docs/handbook/2/objects.html
3. TS Handbook "Generics" - https://www.typescriptlang.org/docs/handbook/2/generics.html
4. TS Handbook "Unions and Intersections" - https://www.typescriptlang.org/docs/handbook/unions-and-intersections.html
5. TS Handbook excess property checks - https://www.typescriptlang.org/docs/handbook/2/objects.html#excess-property-checks
6. Total TypeScript exercises - https://www.totaltypescript.com/tutorials
7. web.dev "High-performance animations" - https://web.dev/articles/animations-guide
8. MDN "Using CSS transitions" - https://developer.mozilla.org/en-US/docs/Web/CSS/CSS_transitions/Using_CSS_transitions
9. double-rAF mount pattern (MDN requestAnimationFrame) - https://developer.mozilla.org/en-US/docs/Web/API/Window/requestAnimationFrame
10. MDN "@keyframes" - https://developer.mozilla.org/en-US/docs/Web/CSS/@keyframes
11. MDN "animation-fill-mode" - https://developer.mozilla.org/en-US/docs/Web/CSS/animation-fill-mode
12. MDN "Controlling ratios of flex items along the main axis" - https://developer.mozilla.org/en-US/docs/Web/CSS/CSS_flexible_box_layout/Controlling_ratios_of_flex_items_along_the_main_axis
13. Refactoring UI - https://www.refactoringui.com/
14. Atomic Design - https://atomicdesign.bradfrost.com/
15. linear.app - https://linear.app/
16. stripe.com - https://stripe.com/
