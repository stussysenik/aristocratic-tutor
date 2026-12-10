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
