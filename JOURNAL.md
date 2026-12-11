# JOURNAL

Append-only. Decisions and why.

## 2026-12-06 — Design engineering tutoring session
- Continued socratic-tutor session in /data/aristocratic-tutor
- Logged teaching turns in LEARNING.md
- No ULTIMATE.md edit (owner-controlled, no exact change specified)

## 2026-12-06 — Switch to motion
- Switched design-engineering session from disabled-button affordance drill to motion/interaction

## 2026-12-06 — Reply label preference
- User prefers `Next` over `Fork` in replies for this session

## 2026-12-06 — Concept note: words as numbers
- Recorded the vector/averaging concept in LEARNING.md at user request

## 2026-12-06 — Concept notes: latent space and loop rationale
- Recorded the latent-space map concept and the loop research outcome in LEARNING.md at user request

## 2026-12-06 — README: learning loop goal
- Rewrote README.md around the learning loop: learn, log, remember, review, one-click deck
- Links the anki-zero-to-hero companion repo

## 2026-12-06 — SKILL: interactive worksheet mode
- Added coding worksheet mode to SKILL.md: occlusion/fill-in, predict, trace, repair, build
- Method: retrieval first, immediate grading, desirable difficulty, interleaved review, hole logging

## 2026-12-06 — SKILL: evidence-based methods and fading levels
- Added method vocabulary (retrieval, spacing, interleaving, generation, elaboration, contrasting cases, worked-example fading, error spotting, chunking, pretesting)
- Added worksheet levels L1-L3 with a fade rule (training wheels coming off one aid at a time)

## 2026-12-06 — SKILL: question formats and session state
- Added question-format catalog (14 formats) and a resumable session-state line
- Recorded the learning-methods vocabulary as a concept in LEARNING.md

## 2026-12-06 — SKILL: adaptive selection rule
- Added: next exercise = oldest open hole first, else interleave old topic with current

## 2026-12-06 — SKILL: optional primer mode
- Added "primer <topic> [n]" mode: n essential resources (default 3), ordered, with how to go through each fast

## 2026-12-06 — SKILL: dosed re-testing
- Re-discovery loop capped: one re-test per session, growing intervals, retired after 2 clean passes

## 2026-12-06 — SKILL: session shape and reading lists
- Session = 5 graded exercises by default, counted ("3/5"), early stop after 3 misses in a row
- Each session closes with a reading list: general + hole-specific items, tagged [quick]/[working]/[staff]

## 2026-12-06 — SKILL: stage ladder
- Added per-subskill stage ladder S0-S4 (unseen, recognize, produce with aids, solo, explain back)
- State line shows the stage; stage up after 2 clean passes, down after 2 misses; no points or badges

## 2026-12-06 — SKILL: numbered stage ladder and exercise IDs
- Replaced S0-S4 with a numbered 1-5 ladder with names (Seen, Recognize, Guided, Solo, Teach)
- Added exercise IDs <topic>-<n>, cited in log and state line

## 2026-12-06 — SKILL: exercise presentation spacing
- Exercise layout: one context line, blank line, exercise alone; no prose around the question

## 2026-12-06 — Project rules: git and journal
- Added AGENTS.md: one commit per change, journal entry before each commit, append-only LEARNING.md

## 2026-12-06 — SKILL: lengths are pace, not coverage
- Clarified: length parameters shape the batch; breadth and depth stay tracked in the state line

## 2026-12-06 — SKILL: per-turn learning log
- Every exercise turn must append ID, question, answer, grade, hole to LEARNING.md

## 2026-12-06 — SKILL: executable grading
- Code exercises are graded by running a check (test or type assertion), exit code quoted; no check, no grade
- Matt Pocock style type tests make TS exercises compiler-gradable

## 2026-12-06 — SKILL: state schema and trust chain
- Fixed state-line schema with hole IDs (H-n), doubling due intervals, retirement after 2 clean passes
- Trust chain: card -> hole ID -> exercise ID -> check output; Anki exports only verified grades

## 2026-12-06 — SKILL: topic graph with weights
- Nodes/edges as prerequisite graph; holes add weight, half propagates to parents; traversal picks highest reachable weight

## 2026-12-06 — SKILL: accurate description
- Frontmatter now names the worksheet loop, topic graph, and math coverage instead of only math

## 2026-12-06 — SKILL: one ladder
- Removed the parallel L1-L3 worksheet levels; aids now derive from the 1-5 stage ladder
- Removed the duplicate selection rule; the topic graph is the single source

## 2026-12-06 — SKILL: single command list
- Merged the worksheet commands into the one global commands section

## 2026-12-06 — SKILL: slip vs hole
- One-off careless misses get an immediate retry without logging a hole; repeated or systematic misses do log one

## 2026-12-06 — SKILL: question separator
- Presentation rule: context, then a separator (blank line, or --- for longer context), then the question alone

## 2026-12-06 — SKILL: contrast rendering
- Contrasts are rendered as ASCII diffs with the differing token marked ^^^ and a one-line consequence table

## 2026-12-06 — SKILL: headline stays with question
- Headline (ID + label) is one block with the question, after the separator
- Question labeling is a parameter: on by default, off for bare questions

## 2026-12-06 — SKILL: label is Question:
- Headline label fixed to `Question:` with a colon; other words like `Probe` are not used

## 2026-12-06 — SKILL: harden the question format
- Separator is always `---` when context precedes a question (no judgment call on context length)
- Added the invariant reply shape with a pre-send check: separator, `Question:`, question last and alone

## 2026-12-06 — SKILL: before/after case blocks
- State changes render as `Case N - title` with `before:` / `after:` lines

## 2026-12-06 — Task: staff renderer
- tasks/001-staff-renderer.md: note line -> staff SVG via preview.sh; tests pin pitch -> y position

## 2026-12-06 — SKILL: goals and estimates
- Goals in GOALS.md; roadmaps map milestones to graph nodes; progress = weighted mastery; speed from pass rate with a confidence

## 2026-12-06 — GOALS.md: goal, roadmap, estimates
- Staff-level web engineer goal with a 5-milestone roadmap and honest low-confidence estimates (4 reps)

## 2026-12-07 — Target cohort: Perplexity, Notion, Baseten
- Mined current SF/NYC listings for 7 role families into tasks/002-target-cohort.md; requirements tagged [text] vs [title] so nothing is inferred from a title
- GOALS.md goal replaced with frontier AI product roles and a 7-track roadmap
- LEARNING.md: cohort session 0 (baseline diagnostic) started; cssgrid-1 asked; grid widths verified in Chrome

## 2026-12-07 — Exact listing duties recovered
- Filled [title] gaps with posting text: Baseten FDE + FDE (Training), Notion Early Career (AI), Perplexity AI Researcher
- Still title-only: Perplexity Applied AI Architect (NYC), the Art Director/brand roles, Notion Product Design Intern

## 2026-12-07 — Ramp and Jane Street added
- tasks/002: Ramp roles (design engineer, applied AI fullstack, FDE x2, product design) and Jane Street roles (SWE, front end, low latency, compiler) with exact requirements
- Added the L1-L4 level ladder: the self-studied PhD equivalent is a reproducible artifact plus public code plus production systems plus math rigor
- Cohort: added the quantitative-reasoning session; session 0 now includes level calibration

## 2026-12-07 — Google and Windmill added
- tasks/002: Google UX roles (8-15 yrs), early-career and AI/ML SWE roles with exact qualifications and comp; Windmill identified (16-person NYC HR-AI SaaS) but its Notion careers page needs JS, so no roles are captured
- Level note: Google design titles are not the entry surface; SWE II Early Career and UX Engineer are

## 2026-12-07 — Software Mansion and Mistral added
- tasks/002: Software Mansion (Kraków, 442 people, RN library makers; SWE STAFF 27-35K PLN) and Mistral (Paris HQ, 250+ roles, Amsterdam office; applied AI, FDE, frontend, AI Scientist, PM families)
- Geography widened to Europe on request; Mistral board read through the public Ashby API (3.7MB JSON parsed with jq, not loaded into context)

## 2026-12-07 - Card mechanism
- cards/: one card per graded exercise (pass or fail), indexed in cards/index.md; first card is grid-1
- Trust chain kept: card -> exercise ID -> check output in LEARNING.md

## 2026-12-07 - Flexbox miss
- H-1 logged: shrink weight is flex-shrink x basis, not flex-grow; the zero-basis sibling cannot pay the deficit

## 2026-12-07 - Session 1 pricing card render
- preview/pricing-card.html + pricing-card.png: the flex-shrink scenario rendered as three real cards (before 24px CTA, fix A flex-shrink:0, fix B min-height:0 scroll) instead of prose; heights measured in-page

## 2026-12-07 16:10 - Provenance convention
- cards/index.md: saved/topic/grade/hole/check/commit columns; each card file opens with a provenance header
- preview artifacts self-describe: an HTML comment header names the session, exercise, commit and what was verified
- Time source: git commit timestamps, never an invented clock time

## 2026-12-07 16:20 - Render numbers corrected
- preview/pricing-card.html: CTA basis made explicit (flex: 0 1 48px); measured tables added per card
- Correction: the CTA in BEFORE is 28px (deficit 20), not the 24px claimed from a scratch page; artifact numbers are now the source

## 2026-12-07 16:37 - Preview restyled
- preview/pricing-card.html: page hierarchy, panel sheets, hairline tables; numbers re-measured after the restyle (list 196, deficit 24, CTA 22 clamped at min-content)
- The CTA is now the clearest lesson: weight 48 vs 0, pays the whole deficit, and still stops at its min-content floor

## 2026-12-07 16:44 - Questions must name their relationship
- SKILL.md: new "Question clarity" invariant - every question names the relationship or concept it probes, options answer that relationship, anchor to the artifact row
- Trigger: an MC with bare-number options left the learner unable to tell what was being asked

## 2026-12-07 16:52 - Separator is mandatory
- SKILL.md: the `---` separator above `Question:` is now a hard invalidity rule, no exceptions
- Trigger: the separator was omitted twice after a correct answer turn

## 2026-12-07 17:02 - Class annotations in previews
- preview/pricing-card.html: every rendered region carries a pinned chip with its class (.card, .features, .cta); lead numbers now measured from the BEFORE card (inner 218, not the 220 border box)
- SKILL.md: markup annotation is now part of the presentation contract

## 2026-12-07 17:12 - Visual scenarios ship as versioned artifacts
- SKILL.md: every new scenario that can be rendered visually gets an HTML artifact under preview/, a screenshot, and a mention in the reply; each revision is committed
- Version chain so far for the flex-shrink scenario: a0d76b0 -> 3949aac -> 50ec5c4 -> 6262bd6 -> 462716e

## 2026-12-07 17:20 - Annotated preview regions
- preview/pricing-card.html: class chips pinned to each region (.card/.features/.cta); lead numbers now measured from the BEFORE card (inner 218, list 200, overflow 30, CTA 19)
- SKILL.md: markup annotation is part of the presentation contract
- Re-measured after annotation: numbers shift with rendering context; the artifact measures itself, so it stays honest - git history keeps each version

## 2026-12-07 17:24 - Grow scenario artifact
- preview/grow-card.html + .png: session 1, 3/5 - the same 260px card without and with .features{flex-grow:1}; annotated chips, measured table
- No-grow: list 200, leftover 10 unused. Grow: list 210, leftover 0. CTA stays 48 in both - grow weight is the grow factor alone

## 2026-12-08 - Compaction ceiling
- AGENTS.md: hard rule - auto-compact at 200k for this model (owner override of the global 180k policy). Trade-off noted: no buffer left for a handoff at the ceiling

## 2026-12-08 - Aided grades
- SKILL.md: pass reached after a definition, hint, or external aid is graded aided, not pass; no streak, no stage-up, hole stays. Owner rule: getting it after reading a definition means it was not known

## 2026-12-08 - Stronger curriculum
- tasks/002-target-cohort.md: appended sessions 15-22 - mock interview loop, DSA x3, system design interview, production craft, sales-adjacent, research critique + second reproduction; sessions 0-14 keep their IDs
- Rigor contract added: stage-4 exit, teach-back, README per artifact, tests, timed drills from session 5, scored mocks at 15/19, DSA done twice (idea then pace), research claims cite primary sources
- Owner scope: OCaml excluded (2026-12-08); Jane Street SWE stays a stretch; pace now ~11 weeks at 2 sessions/week
- GOALS.md roadmap updated; estimates recomputed (progress ~8%, speed 2 of 5 clean passes)

## 2026-12-08 - Curriculum locked, worksheet v1
- tasks/002-target-cohort.md: curriculum and question set locked v1; revisions append as dated versions, nothing edited in place
- worksheet/: new self-study question bank - index.md plus session-01.md (5 questions with answers, hole refs); one file per session, questions first, answers after

## 2026-12-08 - Lock is versioned, not frozen
- Owner clarification: the curriculum is locked to this date, time and goal as a versioned baseline - it stays self-updating through appended revisions
- tasks/002-target-cohort.md and worksheet/index.md reworded from "frozen" to versioned lock

## 2026-12-10 - Shrink weight miss again
- LEARNING.md: H-1 re-test answered C (equal shrink factors) - the factor alone is still not the weight (shrink x basis: 0 vs 48); worked example given, close variant asked, H-1 stays open

## 2026-12-10 - Aided variant logged
- LEARNING.md: footer-weight variant answered A (correct) but aided by the worked example - no streak, H-1 stays open
- Session 2 opened with the react-union probe (exclusive props union), answer pending

## 2026-12-10 - Props union hole
- LEARNING.md: react-union answered C ({ icon } | { label }) -> H-4 logged: a union of object types is not exclusive; close the other branch with `?: never`; narrow predict question asked

## 2026-12-10 - Union mechanism explained
- LEARNING.md: narrow predict answered A ({ icon, label } slips through); explained the two checks (member assignability + excess check over all member keys); H-4 stays open
- 3/5 opened: controlled/uncontrolled TextField union as the transfer probe, answer pending

## 2026-12-10 - Transfer probe passed
- LEARNING.md: textfield-union answered A (aided - the explanation preceded it); H-4 stays open
- 4/5 opened: the polymorphic `as` prop (tag <-> props relationship), answer pending

## 2026-12-10 - Generic inference hole
- LEARNING.md: polymorphic-as answered C (T widens to ElementType) -> H-5 logged: T is inferred from the `as` argument, so it is exactly "a"; narrow inference question asked

## 2026-12-10 - Inference confirmed
- LEARNING.md: narrow answered A (T inferred from the argument); H-5 stays open
- 5/5 opened: JSX spread order (which className wins), answer pending

## 2026-12-10 - Session 2 closed
- LEARNING.md: spread-order answered A -> clean pass; session 2 closed 5/5 (1 clean pass of 8 reps - aided passes do not count)
- GOALS.md: estimates re-read from the log - speed 23% (3 of 13), progress ~8% held, confidence now MEDIUM (13 reps)
- Reading list appended: react.dev TypeScript guide, TS Handbook Object Types + Generics, Unions and Intersections (H-4), Total TypeScript exercises (H-5)

## 2026-12-10 - Reading list tracked
- SKILL.md: reading lists live in the session-close entry of LEARNING.md; completion appends `read: <item>`, never edits the list
- Why: owner asked for append-only progress tracking; LEARNING.md is already the one home, a second file would duplicate it
- Superseded same day: owner argued the queue deserves its own ledger - see "Reading ledger opened"

## 2026-12-10 - Reading ledger opened
- READING.md: new append-only ledger (`add`/`read` lines), seeded with the session 2 items; unread = an add with no matching read
- SKILL.md: reading lists now land in READING.md, not the session-close entry of LEARNING.md
- LEARNING.md: supersession line appended; the old list stays as history
- Why: owner point - the log is a narrative, the reading queue is a standing track queried often; one home, displaced not duplicated

## 2026-12-10 - Ledger keeps context
- READING.md: header now states date + session + conditions are mandatory on every line; context is never stripped when appending
- Owner instruction 2026-12-10

## 2026-12-10 - Shrink split rendered
- preview/shrink-split.html + .png: the 240px row (nav 200, main 100, both shrink 1), widths measured in-page - 160/80, weights 200:100, paid 40/20; the equal-share prediction is marked wrong on the artifact
- LEARNING.md: H-1 re-test #2 missed again (equal-share belief); paint instead of prose, close variant asked

## 2026-12-10 - Order misconception
- LEARNING.md: swapped-bases variant answered C (first item pays) -> miss; weight is per item (shrink x basis), order is irrelevant. H-1 parked for this session (dosed), motion continues

## 2026-12-10 - Motion probe passed
- LEARNING.md: motion-property answered A (transform composited, left/margin trigger layout) -> clean pass
- 3/5 opened: does a toast mounted with its open class fade in, answer pending

## 2026-12-10 - Mount transition hole
- LEARNING.md: mount-transition answered B (first-frame intercept) -> H-6 logged: transitions animate a style change, not an initial value; narrow pattern question asked

## 2026-12-10 - Transition needs a from
- LEARNING.md: mount-transition narrow answered B again -> explained (no previous computed value on insert; a flush only defers the change one frame); contrast probe on @keyframes with an explicit from

## 2026-12-10 - Contrast confirmed
- LEARNING.md: mount-animation answered A (animation carries its own from), graded aided; H-6 stays open for a spaced re-test
- 4/5 opened: prefers-reduced-motion fallback for a slide-in, answer pending

## 2026-12-10 - Reduced motion passed
- LEARNING.md: reduced-motion answered A (keep function, drop motion) -> clean pass
- 5/5 opened: interrupted transition retargeting, answer pending

## 2026-12-10 - Interruption hole
- LEARNING.md: interrupted-transition answered B (run to completion) -> H-7 logged; contrast probe asked (the same interruption against a keyframe animation)

## 2026-12-10 - Session 3 closed
- LEARNING.md: interrupt contrast answered C -> miss, explained (transition retargets from the present value; a removed animation snaps); session 3 closed 5/5, 2 clean passes of 8 reps
- READING.md: session 3 reading list appended (4 items, hole refs kept)
- GOALS.md: estimates re-read from the log - speed 24% (5 of 21), progress ~9%, confidence MEDIUM (21 reps)

## 2026-12-10 - Session 4 closed
- LEARNING.md: H-1 re-test #3 missed (equal-share belief again; weight = shrink x basis), H-6 re-test clean pass #1, design-token/layers/hero-cta clean; session 4 closed 5/5, 4 clean passes of 5 reps
- Owner: options only at stage 2 (recognize); stage 3+ asks free-form answers - logged as a format preference
- READING.md: session 4 reading list appended (4 items)
- GOALS.md: estimates refreshed - speed 35% (9 of 26), confidence MEDIUM (26 reps)

## 2026-12-10 - Nix dev environment + preview artifacts
- README.md: added a Development environment (Nix) section; flake.nix pins the dev shell, .envrc enables direnv, flake.lock committed for reproducibility
- .gitignore: ignores .direnv/ (generated)
- preview/shrink-reverse.html + .png: session 5 exercise artifact (H-1 re-test #4, pre-shrink setup only so it never answers the question)
- LEARNING.md: session 5 progress (1/5, H-1 re-test #4 missed - weight = shrink x basis again)

## 2026-12-11 - Shrink contrast
- preview/shrink-contrast.html + .png: session 5 follow-up artifact - two rows, same frame and bases, only B's shrink factor differs (1 vs 3); paid cells never computed, so it never answers the question
- LEARNING.md: H-1 narrow contrast asked (which quantity decides the split)

## 2026-12-11 - Shrink reversal
- Contrast answer D (miss #5 on H-1) - worked example given with measured widths: row P 160/80, row Q 176/64 (weight = shrink x basis)
- preview/shrink-reversal.html + .png: close variant - A basis 200px shrink 1 vs B basis 100px shrink 4; B's basis is half A's but its factor is 4x, so basis-alone and equal-share answers both reverse; paid cells never computed
- LEARNING.md: contrast graded (miss) + close variant asked

## 2026-12-11 - Justify axis
- Close variant answer A (miss #6 on H-1) - weights A 200 vs B 400, measured 180/60 (paid 20/40); H-1 rests now, dosing exhausted
- preview/justify-axis.html + .png: session 5 exercise 2/5 (H-2) - 260x160 flex row, justify-content: center + align-items: flex-end, ghost items never placed so the artifact never answers the question
- LEARNING.md: close variant graded (miss) + H-2 asked

## 2026-12-11 - Auto margin
- H-2 answer B (clean pass) - justify-content is main axis, align-items is cross axis
- preview/auto-margin.html + .png: session 5 exercise 3/5 (H-3) - 300px row, justify-content: center + margin-left: auto on item 2; ghosts never placed, only a free-space chip, so the artifact never answers the question
- LEARNING.md: H-2 graded (clean pass) + H-3 asked

## 2026-12-11 - Auto margin narrow
- H-3 answer A (miss #1) - the answer assumed justify-content gets the 180px first
- LEARNING.md: miss logged + narrower question asked; no new artifact - the probe stays on the same scenario (preview/auto-margin.html)

## 2026-12-11 - Topic switch
- H-3 narrow question skipped on request - no grade, H-3 stays open in the due queue
- LEARNING.md: switch logged; next exercise picks a new topic (due queue H-4, H-5, H-7 still available)
## 2026-12-11 - Session 6 opened
- LEARNING.md: session 6 opened without flexbox (owner request); plan react-union, polymorphic-as, motion, design system, css-grid; H-4 re-test asked (1/5)

## 2026-12-11 - Reading links index
- READING.md: appended a Links index (16 URLs) for every queued item; ledger lines untouched; each URL checked with curl (HTTP 200) before writing

## 2026-12-11 - Union re-test re-angled
- LEARNING.md: 1/5 H-4 re-test re-asked from a new angle (Loose vs Strict union, what `?: never` changes); the original question stays open, not answered
