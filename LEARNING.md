# LEARNING

Append-only. One dated line/entry per learning.

## 2026-12-06 — Learning Session: Design Engineering

- Session name: `design-engineering-2026-12-06`
- Mode: socratic-tutor (diagnostic -> teaching loop -> mastery check)
- Topic: Design engineering (the craft discipline where design meets engineering — visual systems, motion, interaction detail; Emil Kowalski lineage unless the diagnostic says otherwise)
- Status: diagnostic complete (3 turns, user requested direct answer); teaching not started
- Subskills:
  - Definition & scope — what design engineering is vs frontend engineering vs pure design
  - Visual systems — type, spacing, color, hierarchy
  - Motion & interaction — timing, easing, states, micro-interactions
  - Design <-> code bridge — tokens, components, Figma-to-code, ownership
  - Taste calibration — judging good vs merely functional; critique
  - Case studies — products known for the craft (Linear, Vercel, Arc, etc.)

### Skill map (initial)
- Definition & scope: 1/5 (heard of it; framed as "glorified frontend"; can't name the boundary)
- Visual systems: 0/5
- Motion & interaction: 1/5 (associated motion with the role)
- Design <-> code bridge: 0/5
- Taste calibration: 0/5
- Case studies: 0/5
- Overall: 2/30 (~7%)

### Holes in understanding (live)
- 2026-12-06 turn 1 (diagnostic): user frames design engineering as "the design x engineering trend of glorified frontend" — candidate hole: the discipline collapsed into frontend work. Untested whether they can name what design engineers do that a standard frontend engineer doesn't. Next probe tests exactly that boundary.
- 2026-12-06 turn 2 (diagnostic): "no clue" on the boundary with senior frontend — subskill "Definition & scope" starts at 0/5. No wrong claim to probe; this is a blank, not a misconception. Next probe moves to a concrete artifact to see if recognition exists even without the term.
- 2026-12-06 turn 3 (diagnostic): "no clue" again; guessed "motion design?" then asked for the difference. Signal: motion is associated, but scope is unclear. Gave a concrete example (Linear drag interaction) and re-tested by asking them to name what the example shows beyond motion.
- 2026-12-06 turn 4: user asked for the answer directly ("just tell me" equivalent). Direct explanation given: design engineering = owning interface *feel* as an engineering problem (motion, states, visual detail, input paths, design-system/code bridge) with enough design taste to decide what should happen and enough engineering to ship it; not motion-only, not generic frontend polish. Next: retest boundary with one concrete classification question.

### Notes
- Update this file after each diagnostic/teaching turn when understanding is demonstrated or a hole is exposed.

## 2026-12-06 — Learning Session: Looped Transformers (GLM-5.4 / LoopCoder-v2)

- Session name: `looped-transformers-glm54-loopcoder-2026-12-06`
- Mode: socratic-tutor (diagnostic -> teaching loop -> mastery check)
- Topic: Looped/Loop Transformer architecture (e.g. Z.ai GLM-5.4, LoopCoder-v2)
- Status: diagnostic in progress (Question 1/5, narrowed)
- Subskills:
  - Core loop idea (what repeats vs what doesn’t)
  - Why loop (compute/parameter tradeoff)
  - Mechanics (state/KV/cache/gating/stability)
  - Evidence & limits (non-monotonic loop count, saturation)
  - Practical tradeoffs (latency/memory/when to use)
  - Positioning (vs CoT, deeper nets, MoE, UT)

### Holes in understanding (live)
- [explained] Q1 core loop idea: user reached "same 28 weights, passes doubled" but could not derive the why-loop tradeoff after 3 probes. Direct explanation given: loops buy depth-of-computation per token cheaply (weights = stored capability; loops = repeated refinement), cost = latency + engineering fragility (activation gating, KV-cache tricks). Retest posed: "why not loop 10 times?" -> tests saturation/non-monotonicity.
- Skill map after diagnostic: core loop idea 2/5 (forming), why-loop 1/5, mechanics 0-1/5, evidence & limits 0/5, practical tradeoffs 0-1/5, positioning 0-1/5.
- 2026-12-06 turn 2: user asked "define depth" and drifted into etymology tangent. Gave short definition: depth = number of sequential transformation steps a token's vector goes through; each layer = one pass of vectorized math refining the token's representation. Retest on loop saturation still open.
- 2026-12-06 turn 3: saturation question — user answered "maybe error is introduced". Partially right (direction: representation drifts/degrades), but vague on cause. Direct explanation given: activations get re-amplified each iteration and the model is trained at a fixed loop count, so loop 3+ is out-of-distribution drift, not free depth. Retest moved to gating (mechanics subskill): what role do GLM-5.4's per-token gates play?
- 2026-12-06 turn 4: user admitted no LLM internals knowledge (embedding, residual stream, activations) and asked to learn from the ground up, citing representation engineering. Pivot: rebuild foundations first, then return to loops/gating. Subskill order revised — foundations (what a token vector is, residual stream) inserted before mechanics. First probe: what is a token inside the machine before layers touch it.
- 2026-12-06 turn 5: user asked for the full fundamentals + LLM history summary. Delivered compact chain (token -> embedding -> layer stack -> logits) + era timeline (word2vec -> Transformer 2017 -> scaling -> RLHF -> reasoning -> loops). User asked for breadth here, so direct-summary mode accepted temporarily; Socratic check question queued: what lives in an embedding vector.
- 2026-12-06 turn 6: user pushed back — expected the socratic-tutor method, not a summary dump. Correction logged. Return to strict one-question mode; re-ask the embedding-vs-dictionary question narrowed.
- 2026-12-06 turn 7: bank/river question — user guessed tokenization + "similarity vectors"; narrowed once (same token, same starting vector — difference must come from elsewhere); user stuck ("no clue"). Direct explanation given: attention — each token reads the other tokens in view, so "bank" pulls in "river" or "account" and its vector becomes context-dependent. This is the Transformer's core move. Retest queued: the classic "it" coreference question.
- 2026-12-06 turn 8: user skipped the coreference retest with a philosophical aside ("mirror technology"). Acknowledged the insight in one line (model learns the statistical structure of human language) and held the loop: re-asked the "it" question concretely — what must the model look at when it reaches "it".
- 2026-12-06 turn 9: user asked for the name of the concept. Named it: coreference resolution, implemented by attention heads that link a pronoun to its antecedent ("it" -> "the animal"). Vocabulary logged. Retest queued: Winograd schema — "the trophy didn't fit in the suitcase because it was too big" — what does "it" refer to and why.
- 2026-12-06 turn 10: Winograd retest — user answered "no clue". Hint given (swap "big" -> "small" to flip referent). User still stuck (2nd probe). Direct explanation: "too big" -> trophy (the object being placed is too big to fit); "too small" -> suitcase (container too small). Difference vs animal/street: "tired" matches only animals (word-property match); big/small fits either noun, so the model must reason about the fitting situation (roles + world knowledge). This is a Winograd schema — a test of situational reasoning, not just association. Retest queued: connect back to loop topic — why might "more depth/loops" help on Winograd-like cases.
- 2026-12-06 turn 11: user asked how Winograd/foundations connect to looped transformers. Answered: loops = cheap extra depth; depth = more refinement steps for hard context/situation reasoning; this is why GLM-5.4 loops. Returned to open retest (why would a 2nd pass help on Winograd-like cases).

### Evidence / sources
- https://thenewstack.io/zai-glm54-loop-transformer/
- https://arxiv.org/html/2606.18023
- https://aclanthology.org/2026.findings-acl.796/
- https://github.com/csjianyang/loopcoder

### Foundations reference (delivered turn 5, kept here so it is not chat-only)
- The chain: text -> tokens -> embedding (one long list of numbers per token, its meaning coordinates) -> layer stack (attention reads other tokens; MLP refines the list) -> residual stream (the running list, refined layer by layer; depth counts these steps; loops re-run them) -> logits over vocabulary -> next token -> repeat.
- Eras: ~2013 word2vec (meaning = vector arithmetic) | 2014-16 seq2seq + attention | 2017 Transformer (attention is all you need; no recurrence) | 2019-20 GPT-2/3 scaling | 2022 ChatGPT/RLHF alignment | 2024-25 reasoning era (think-before-answer compute, MoE) | 2025-26 depth revisited (looped transformers: GLM-5.4, LoopCoder-v2 — current topic).

### Notes
- Update this file after each diagnostic/teaching turn when understanding is demonstrated or a hole is exposed.

## 2026-12-06 — Learning Session: Design Engineering (teach turn 5)

- Session name: `design-engineering-2026-12-06`
- Mode: socratic-tutor (diagnostic -> teaching loop -> mastery check)
- Topic: Design engineering (design meets engineering)
- Status: teaching turn 5 answered; retest queued
- Holes:
  - Turn 5: user asked whether the redefinition is new. Answered: reframing feel as engineering problem; motion is one owned slice, not the whole role. Retest: next concrete artifact should separate feel vs works without motion-only framing.

## 2026-12-06 — Learning Session: Design Engineering (teach turn 6)

- Status: teaching turn 6 partial; retest queued
- Holes:
  - Turn 6: user named unclickable and some accessibility for disabled button; vague on concrete affordances (focus, screen-reader name/state, visual contrast, reason). Next probe: keyboard/screen-reader behavior

## 2026-12-06 — Learning Session: Design Engineering (teach turn 7)

- Status: teaching turn 7 explained; retest queued
- Holes:
  - Turn 7: user said disabled = untouchable and should read out loud; vague on concrete output. Explained: screen reader should announce name, role, disabled state (example: "Save, button, dimmed"); visual should still show state and reason when possible. Retest: what should appear near a disabled Save button when the form is incomplete

## 2026-12-06 — Learning Session: Design Engineering (teach turn 8)

- Status: teaching turn 8 probing
- Holes:
  - Turn 8: user suggested clicking disabled Save could open dialog, or inputs should show incompleteness; contradiction exposed (disabled = not clickable) but not resolved. Probe: can a disabled button receive a click

## 2026-12-06 — Learning Session: Design Engineering (teach turn 9)

- Status: teaching turn 9 progressing
- Holes:
  - Turn 9: user correctly answered disabled button cannot receive click. Reconcile with earlier “click to show dialog” suggestion still pending; probe moved to how incompleteness is communicated

## 2026-12-06 — Learning Session: Design Engineering (teach turn 10)

- Status: teaching turn 10 probing
- Holes:
  - Turn 10: user said “bumpers in read” near incomplete inputs; likely means red borders/markers but unclear. Clarification needed

## 2026-12-06 — Learning Session: Design Engineering (teach turn 11)

- Status: teaching turn 11 explained; retest queued
- Holes:
  - Turn 11: user could not name non-color incomplete-field cues; guessed haptics. Explained: text near field (e.g. "Email is required"), icon/label clarity, and screen-reader state; color not sole signal. Retest: where should the error message appear

## 2026-12-06 — Learning Session: Design Engineering (teach turn 12)

- Status: teaching turn 12 probing
- Holes:
  - Turn 12: user placed error “right near” or “inside the input”; near is good, inside-input confusion remains. Probe: what happens to inside-input message when typing starts

## 2026-12-06 — Learning Session: Design Engineering (teach turn 13)

- Status: teaching turn 13 probing
- Holes:
  - Turn 13: user thinks inside-input error disappears while typing and may update character-by-character; contradiction surfaced (disappearing message cannot be read). Probe: readability while typing

## 2026-12-06 — Learning Session: Design Engineering (teach turn 14)

- Status: teaching turn 14 probing
- Holes:
  - Turn 14: user suggested error text on the right of the field after inside-input conflict. Partial: can work on wide layouts, weak on narrow screens and reading order. Next probe: phone width

## 2026-12-06 — Learning Session: Design Engineering (teach turn 15)

- Status: teaching turn 15 explained; retest queued
- Holes:
  - Turn 15: user could not place error on narrow phone after misses. Explained: put error text on line under field so it stays visible while typing and stays close to field. Retest: visibility while typing

## 2026-12-06 — Learning Session: Design Engineering (teach turn 16)

- Status: teaching turn 16 explained with ASCII; retest queued
- Holes:
  - Turn 16: user asked for ASCII and said idk on message disappearance. Showed before/after; retest: should error stay after valid input

## 2026-12-06 — Learning Session: Design Engineering (teach turn 17)

- Status: teaching turn 17 progressing
- Holes:
  - Turn 17: user correctly answered error should not stay after valid input. Next probe: when should the error first appear

## 2026-12-06 — Learning Session: Design Engineering (teach turn 18)

- Status: teaching turn 18 probing
- Holes:
  - Turn 18: user proposed showing error only after Save when incomplete; good partial rule. Missing: user may leave field early and needs feedback before Save. Probe: blur/leave-field case

## 2026-12-06 — Learning Session: Design Engineering (teach turn 19)

- Status: teaching turn 19 explained; retest queued
- Holes:
  - Turn 19: user said “as soon as you leave it” and noted strictness depends. Correct direction. Explained tradeoff: early noisy errors feel harsh; late-only errors hide problems. Common rule: show after leave/submit, clear as soon as fixed. Retest: when to clear

## 2026-12-06 — Learning Session: Design Engineering (teach turn 20)

- Status: teaching turn 20 probing
- Holes:
  - Turn 20: user said clear error “after it's wrong evaluation” (ambiguous). Probe: whether ana@mail.com is valid

## 2026-12-06 — Learning Session: Design Engineering (teach turn 21)

- Status: teaching turn 21 progressing
- Holes:
  - Turn 21: user reconciled valid input means error goes away. Next probe: summarize disabled Save + field error relationship

## 2026-12-06 — Learning Session: Design Engineering (teach turn 22)

- Status: teaching turn 22 probing
- Holes:
  - Turn 22: asked why Save still disabled; user answered “it gets de-disabled” (condition mismatch). Probe: incomplete form => disabled or enabled

## 2026-12-06 — Learning Session: Design Engineering (teach turn 22 follow-up)

- Status: teaching turn 22 corrected
- Holes:
  - Turn 22 follow-up: user corrected to incomplete form => Save disabled. Next probe: connect disabled Save to visible reason

## 2026-12-06 — Learning Session: Design Engineering (teach turn 23)

- Status: teaching turn 23 progressing
- Holes:
  - Turn 23: user connected disabled Save reason to Email is required message (correct). Next probe: what action user should take next

## 2026-12-06 — Learning Session: Design Engineering (switch to motion)

- Status: switched subskill after user feedback
- Holes:
  - User felt disabled-button drill was not productive; switch to Motion & interaction

## 2026-12-06 — Learning Session: Looped Transformers (resume)

- Status: resumed looper session after label detour
- Holes:
  - Re-asked: when you read a hard sentence twice, what can change the second time?

- Turn 24: user said looping = going deeper for next-token prediction. Direction correct: more compute per token, same parameters. Next probe: what the first pass gives the second

- Turn 25: user said second pass predicts next words/sentences. Correction: intermediate passes emit nothing; they refine the same sentence's meanings. Only the last pass predicts the next token. Next probe: what could push "it" to change its guess

- Turn 26: user lost on trophy example. Re-explain from scratch with the full sentence, then one yes/no probe

- Turn 27: user probed whether meaning is engineering. Answer: the sentence is the test, the mechanism is the subject. Next probe: how "it" gets information from "trophy" (attention)

- Turn 28: user wants a concrete defined scenario instead of holding one in their head. Gave a toy 2-number example and asked one probe

- Turn 28: user wants a fixed, defined scenario. Gave one: toy vectors for trophy/suitcase/it, pass 1 leans suitcase, pass 2 flips to trophy. Next probe: which words must connect first for the flip

- Turn 28: user wants a defined example with concrete numbers. Provided toy 2-number vectors for trophy/suitcase/it, pass 1 leans suitcase, pass 2 flips to trophy. Next probe: what pass 2 has that pass 1 didn't

- Turn 29: user wants a fixed scenario with numbers. Gave hop-chain scenario: it -> big -> trophy, one layer = one hop. Next probe: how many hops from "it" to "trophy"

- Turn 29: user wants a fully defined scenario. Fixed it: same sentence, score table for "it" after pass 1 (suitcase 0.6, trophy 0.4) and pass 2 (trophy 0.7, suitcase 0.3). Next probe: what makes the score flip

- Turn 30: user said they don't understand the "conventional math". Reset to the dumbest version: word = two numbers, mixing = averaging, worked one average by hand. Next probe: which word the first number moved away from

## 2026-12-06 — Concept: words as numbers

- A word is a list of numbers (a vector). With 2 numbers: [a, b]
- Mixing two words = averaging their numbers, one position at a time
- Example: [0.5, 0.5] mixed with [0, 1] -> [(0.5+0)/2, (0.5+1)/2] = [0.25, 0.75]
- Averaging pulls a word toward the other word's numbers

- Turn 31: user answered "0.5 or how to do it" for averaging [1,0] and [0,1]. Confirmed [0.5, 0.5], showed per-position averaging. Next probe: average [0.25, 0.75] with [1, 0]

- Turn 32: user knows the arithmetic but not what it means for the words. Explained: each number is a coordinate (how trophy-like, how suitcase-like); averaging = blending, moving halfway. Next probe: what "it" gains and loses after blending with suitcase

- Turn 33: user asked for an ASCII map of latent space. Drew the 2-number toy map with trophy, suitcase, and "it" at start/pass1/pass2. Next probe: which word "it" is closer to after pass 2

- Turn 33: drew the 2D toy latent map (trophy top-left, suitcase bottom-right, it start/pass1/pass2). Noted real models use thousands of dimensions. Next probe: after pass 2, closer to trophy or suitcase

## 2026-12-06 — Concept: latent space map

- A word = a point in space; each number = how much it "looks like" something
- Our toy: 2 numbers (trophy-ness, suitcase-ness); real models: thousands of numbers
- A layer moves the points (each word blends with the words it looks at)
- A loop = run the same move again
- Map: T top-left, S bottom-right; "it" starts center, pass 1 drifts toward S, pass 2 drifts back toward T

## 2026-12-06 — Concept: why loop, research outcome

- Looping = more compute depth with the same parameters (same layers, run twice)
- Each pass refines the guess: pass 1 gives a rough reading, pass 2 corrects it using what pass 1 found
- Research outcome: looped models match or beat deeper non-looped models with far fewer parameters; biggest gains on tasks that need several steps (multi-hop reasoning, algorithmic tasks, hard pronoun cases)
- Not magic: on easy inputs extra passes barely help; the gain is on hard multi-step ones
- Caveat: extra passes cost time and compute, so loops are usually trained to stop when the answer stops changing

## 2026-12-06 — Learning Session: Frontend Interview Prep (switch)

- Status: switched from looped transformers to frontend interview prep
- Scope: React bread-and-butter, Frontend Interview Handbook, LeetCode-style JS, frontend fundamentals
- Last looper state: latent-space map explained, loop rationale recorded (see concept entries above)
- Next: start with the React render model

- Resources for this track: bfe.dev, greatfrontend (plus Frontend Interview Handbook, LeetCode-style JS)

- Turn 34 (frontend): user said setCount updates the hook/variable and the click handler. Partly right: it schedules a re-render; the current handler's variable does NOT change. Next probe: what is count right after setCount(5) in the same handler

- Turn 35 (frontend): user insisted count is updated by setCount. Explained with concrete snippet: handler logs old value; next render gets new value. Next probe: setCount(count+1) twice in one handler

- Turn 36 (frontend): user said console.log prints 1. Corrected: prints 0 (snapshot closure). Next probe: setCount(count+1) twice in one handler from 0

- Turn 37 (frontend): user reframed as UI = f(state), setCount makes the change. Confirmed model; re-asked double setCount probe (both lines read the same 0)

- Turn 38 (frontend): user said updater form twice gives 2. Correct: updaters run at apply time in order. Next topic probe: why list items need keys

- Turn 39 (frontend): user said key is the iterator/id for traversal. Refined: key = identity across renders, used to match old and new list items. Next probe: index keys + insert at top

- Turn 40 (frontend): user described inserting an item; asked topic count. Summarized track so far; re-asked the index-key input probe

## 2026-12-06 — Target roles and topic plan (frontend)

- Targets: Notion, Software Mansion, similar; roles: inference engineer, FDE, software growth, product designer
- Plan (priority order):
  1. React render model: snapshots, batching, updater functions (done)
  2. Keys/lists and identity (done)
  3. Hooks: useEffect deps/cleanup/races, useMemo/useCallback, useRef
  4. Controlled vs uncontrolled inputs, forms
  5. Composition: compound components, context, reducers
  6. Performance: memo, virtualization, re-render profiling, transitions
  7. JS bread-and-butter: debounce/throttle, promises, deep clone, LRU, event emitter
  8. Frontend system design: autocomplete, infinite scroll, optimistic UI, undo
  9. Browser fundamentals + accessibility states
- Note: product designer angle covered by design-engineering track (disabled states, errors)

## 2026-12-06 — Anki substrate connection

- Found repo: stussysenik/anki-zero-to-hero (public, 2026-12-06) - LLM-powered Anki deck generator
- Pipeline: prompt.md + topic -> build_{topic}.py (genanki) -> {Topic}_Z2H.apkg
- Plan: shape session notes into card-ready Q/A pairs so a deck can be generated later

- Turn 41 (frontend): user said "after one second" for the interval effect. Corrected: effect runs after first render; interval fires every second; no cleanup here = leak. Next probe: what the effect should return

- Turn 42 (frontend): user said "return callback... idk". Showed the cleanup: return () => clearInterval(id). Next probe: cleanup timing with [userId] deps

## 2026-12-06 — Concept: learning methods vocabulary

- Retrieval practice: pull from memory instead of rereading
- Spaced repetition: revisit at growing intervals
- Interleaving: mix topics instead of blocking one
- Generation effect: produce the answer, don't read it
- Elaboration: explain why each step is valid
- Contrasting cases: compare a near-miss with the correct one
- Worked example then faded guidance: study one, then solve with fewer aids
- Error spotting: find planted bugs; trains pattern matching
- Chunking: group small facts into bigger units
- Pretesting: guess first; wrong guesses still prime

- Question formats added to SKILL.md: multiple choice, true/false+justify, fill-in, predict output, trace table, spot the bug, contrast, explain back, counterexample, what-breaks-if, order steps, match pairs, free recall, mini build
- Session state line per active session: topic, level, streak, open holes, next review

- Worksheet 1 (useEffect cleanup, L1): user answered "setCount?" for hole 1, unsure hole 2. Grade: fail. Hole: confuses useState setter with timer cleanup. Hint given: what stops a setInterval timer; what should restart the effect

- User asked for adaptive level up/down and dynamic test selection. Confirmed: fade rule (3 passes up, 2 misses down) + selection rule added: oldest open hole first, interleaved with current topic

- Worksheet 1 follow-up: user said "i don't know" for the timer-cancel function. Explained clearInterval(id) (pair: setInterval/clearInterval, setTimeout/clearTimeout). Re-test queued: clearTimeout variant

## 2026-12-06 — Learning Session: TypeScript/JavaScript (start)

- State: frontend/TS-JS · 1 (seen) · streak 0 · open holes: 0 · next review: none
- Mechanics confirmed: session batch fixed (5), total pool grows as gaps are found; gaps quantified by stage + hole log

## 2026-12-06 — Learning Session: LLM math + representation engineering (start)

- State: llm-math · 1 (seen) · streak 0 · open holes: 0 · next review: none
- Format under test: worksheet mode applied to LLM internals (attention math, softmax, representations)

- Worksheet llm-1: user didn't know softmax. Guided step 1: dot products -> scores [1, 0]; gave exp values, asked them to finish the division

## 2026-12-06 — Learning Session: Breakdance powermoves (topology + physics)

- State: bboy · 1 (seen) · streak 0 · open holes: 0
- Caveat: mechanics framing only; exact technique needs a practitioner - don't invent verified specifics

- Added biomechanics to the framing: limb shape changes moment of inertia, joint stacking, load paths

- bboy-1 follow-up: user generalized "all powermoves are hips and legs". Correction: legs generate entry momentum, but flares load arms, headspins balance on head/shoulders, core transfers everything

- tsjs type test: user said noobie, wants to accelerate into web fundamentals. Gave the answer (number | string) and a close variant

- Fundamentals probe 1 (reference semantics): answered "2". Pass - a and b share one object
- Fundamentals probe 2 queued: var + setTimeout

- Probe 2 (var + setTimeout): answered "1, 2, 3". Fail - var is one shared binding; callbacks run after the loop and all see 3. Close variant queued: same loop with let

- Probe 2 clarification: user asked what the 0 in setTimeout means. Explained: minimum delay, callback queues as a macrotask after the current synchronous code

- Probe 2 variant (let + setTimeout): answered "1,2,3". Fail - let makes a fresh binding per iteration, so it prints 0 1 2. Explained var vs let capture

## 2026-12-06 — Learning Session: git fundamentals (start)

- Parked: tsjs session (pending: 1 + '2' / 1 - '2')
- State: git · stage 1 (seen) · streak 0 · holes none · due 0

- git-1 clarification: user asked about echo and >. Explained stdout redirection; re-asked status output

- git-1: user asked for before/after annotation of status columns. Showed `M ` (staged) vs ` M` (unstaged); next question: after git add

## 2026-12-06 — Learning Session: music theory (start)

- Parked: git session (pending: Case 4, echo c > f.txt)
- State: music · stage 1 (seen) · streak 0 · holes none · due 0
- Want: unicode visuals, classical depth

- music-1: ruler looked awkward; user wants staff lines. Showed 5-line treble staff with line notes E G B D F; asked space above bottom line

## 2026-12-06 — Learning Session: poker theory (start)

- Parked: music session (pending: space above bottom line)
- State: poker · stage 1 (seen) · streak 0 · holes none · due 0
- Angle: theory -> real-life decision making

- poker-1: answered "$400" for equity. Hole H-1: equity is a percentage, not dollars. Explained 33% (100 into 300); close variant queued: 100 into 300 pot

## 2026-12-07 — Learning Cohort: Perplexity/Notion/Baseten target roles (start)

- Evidence: tasks/002-target-cohort.md - exact open SF/NYC listings for the 7 role families, mined 2026-12-07
- Ideal-candidate spine: browser craft, taste, applied AI, systems, customer translation, research, public evidence
- Plan: 13 sessions (shared spine then role branches) + session 0 baseline diagnostic
- State: cohort · stage 1 (seen) · streak 0 · holes none · due 0
- Session 0 (baseline diagnostic, 5 probes): cssgrid-1, react-1, eval-1, sql-1, softmax-1 (due hole)
- cssgrid-1 (asked): auto-fit/minmax grid at 700px vs 480px, 3 items - answer pending
  - Verified in Chrome 2026-12-07: 700px -> `344px 344px`; 480px -> `480px`
- Expanded 2026-12-07: Ramp and Jane Street added; L1-L4 level ladder built on evidence, not credentials
- Expanded 2026-12-07: Google and Windmill added; Google design roles are 8-15 yrs, so the entry surface there is SWE II Early Career / UX Engineer
- Expanded 2026-12-07: Software Mansion (Kraków, RN library makers) and Mistral (Paris HQ, Amsterdam office) added; geography now Europe too
- level-1 still pending (same question: current evidence + first target level)
- cssgrid-1 still pending
- grid-1 (session 1, 1/5): predict auto-fill vs auto-fit column widths (700px container, 8px gap, 2 items). Answer: auto-fill keeps empty tracks, auto-fit collapses them so items expand. Grade: pass on the mechanism; Chrome check 3x228px vs 2x346px. Hole: none.
- State: css-grid sizing · stage 2 (recognize) · streak 1 · holes none · due 0
- Correction 2026-12-07 (owner): do not reveal a solution after skipped answers - keep the question open; always show session progress as n/5; when naming a solution, define its terms first
- 2026-12-07 H-1 (2/5 flex repair, miss): thought the feature list absorbs the overflow -> the CTA pays all 24px because shrink weight = flex-shrink x basis, and features has basis 0%. Re-test: recognize-level MC, due next turn.
- State: flexbox shrink · stage 1 (seen) · streak 0 · holes H-1 · due 1
- 2026-12-07 convention: every append-only line and card carries the date; exact times come from git commit timestamps (git is the clock); a revision is a new line marking supersession, never an edit
- 2026-12-07 H-1 re-test (2/5, MC): answered "both pay, because both have flex-shrink: 1" -> fail again; the factor alone is not what charges an item. Narrow question (compute both weights from shrink x base) skipped by owner, stays open. H-1 persists, due next session.
- State: flexbox shrink · stage 1 (seen) · streak 0 · holes H-1 · due 1
- 2026-12-07 3/5 flex-grow (MC, artifact preview/grow-card.png): answered B (grow weight = grow factor alone; list 1 vs CTA 0) -> pass. Contrast: shrink weight multiplies by basis, grow weight does not. Hole: none new; H-1 still open.
- State: flexbox grow · stage 2 (recognize) · streak 1 · holes H-1 · due 1
- 2026-12-08 4/5 justify-content (MC, same artifact): answered A (flex-grow at 0 discards leftover) -> miss H-2: leftover space is never discarded; grow only lets items claim it, positioning along the main axis is a separate property (default packs at start). Question stays open.
- State: flexbox adopt/make-familiar · stage 1 (recall) · streak 0 · holes H-1, H-2 · due 1
- 2026-12-08 4/5 retry: answered align-items -> miss (that is the cross-axis property; in a column it moves items left/right, not up/down). 2 of 3 attempts used.
- 2026-12-08 4/5 justify-content: answered justify-content (default flex-start) on the 3rd try -> pass with strong hints. H-2: main vs cross axis still fragile (align-items chosen first).
- State: flexbox · stage 2 (recognize with clues) · streak 1 · holes H-1, H-2 · due 1
- 2026-12-08 5/5 margin auto (MC): answered A (auto = 0) -> miss H-3: auto margins absorb available space (the reason margin: 0 auto centers a block); in a flex container that happens before justify-content. Question stays open.
- 2026-12-08 5/5 margin auto: asked for the definition -> disclosed (auto margins absorb free space; flex resolves them before justify-content). Graded AIDED: owner rule - getting it after a definition counts as not knowing. Answer: B (CTA pushed to bottom, 0 left to distribute). H-3 stays open.
- State: flexbox · stage 2 (recognize) · streak 0 · holes H-1, H-2, H-3 · due 1
- 2026-12-10 1/5 H-1 re-test (MC): answered C (both pay evenly - equal flex-shrink) -> miss again; the factor alone is not the weight: features 1 x 0% = 0, CTA 1 x 48px = 48. Worked example shown, close variant asked.
- State: flexbox shrink · stage 1 (seen) · streak 0 · holes H-1, H-2, H-3 · due 1
- 2026-12-10 1/5 close variant (MC): answered A (footer weight 2 x 60px = 120 vs main 0) -> correct mechanism; graded AIDED (worked example preceded it), no streak, H-1 stays open.
- State: flexbox shrink · stage 1 (seen) · streak 0 · holes H-1, H-2, H-3 · due 1
- 2026-12-10 2/5 react-union (asked): discriminated props for an icon-xor-label Button, which type rejects both - answer pending.
- 2026-12-10 2/5 react-union (MC): answered C ({ icon } | { label }) -> miss H-4: a union of object types is not exclusive - the literal { icon, label } is accepted because every member's keys count as known. Narrow predict question asked.
- State: react-union · stage 1 (seen) · streak 0 · holes H-1, H-2, H-3, H-4 · due 1
- 2026-12-10 2/5 react-union narrow (MC): answered A ({ icon, label } slips through) -> correct; explained: assignability to one member plus the excess check that unions all member keys; `?: never` closes the other branch. H-4 stays open (needs a spaced clean re-test).
- State: react-union · stage 1 (seen) · streak 0 · holes H-1, H-2, H-3, H-4 · due 1
- 2026-12-10 3/5 textfield-union (asked): controlled/uncontrolled TextField, why the uncontrolled branch needs value?: never - answer pending.
- 2026-12-10 3/5 textfield-union (MC): answered A ({ value, defaultValue } would slip through) -> correct; graded AIDED (the explanation preceded it), no streak, H-4 stays open for a spaced re-test.
- State: react-union · stage 1 (seen) · streak 0 · holes H-1, H-2, H-3, H-4 · due 1
- 2026-12-10 4/5 polymorphic-as (asked): with as='a', which props does a polymorphic Box accept - answer pending.
- 2026-12-10 4/5 polymorphic-as (MC): answered C (T widens to the whole element union) -> miss H-5: T is inferred from the given `as`, so it is exactly "a" and the anchor's props apply. Narrow inference question asked.
- State: polymorphic-as · stage 1 (seen) · streak 0 · holes H-1, H-2, H-3, H-4, H-5 · due 1
- 2026-12-10 4/5 polymorphic-as narrow (asked): what T is when as="a" - answer pending.
- 2026-12-10 4/5 polymorphic-as narrow (MC): answered A (T = "a", inferred from the argument) -> correct; the constraint only bounds what inference may pick. H-5 stays open.
- State: polymorphic-as · stage 1 (seen) · streak 0 · holes H-1, H-2, H-3, H-4, H-5 · due 1
- 2026-12-10 5/5 spread-order (asked): <C {...rest} className="box" /> - which className wins - answer pending.
- 2026-12-10 5/5 spread-order (MC): answered A (later field overwrites) -> clean pass.
- State: react component API · stage 2 (recognize) · streak 1 · holes H-1, H-2, H-3, H-4, H-5 · due 1
- Session 2 closed 5/5: 1 re-test miss (worked variant aided), 2 union miss (narrow pass), 3 aided, 4 polymorphic miss (narrow pass), 5 clean. Clean passes this session: 1 of 8 reps.
- Reading list (session 2, React + TS component API):
  - General: [staff] react.dev TypeScript guide (react.dev/learn/typescript) - the official typed-props, children and generics patterns; read it beside the useReducer section
  - General: [working] TypeScript Handbook "Object Types" + "Generics" (typescriptlang.org/docs/handbook) - the two chapters behind today's holes
  - Specific (H-4): [working] TS Handbook "Unions and Intersections" - excess property checks; then rewrite the `?: never` union from memory
  - Specific (H-5): [working] Total TypeScript beginner exercises 6-8 (totaltypescript.com) - generic inference drills
- 2026-12-10 Reading lists moved: READING.md is now the one home (session 2 items migrated); the list above stays as history.
- 2026-12-10 1/5 H-1 re-test #2 (numeric predict, 240px row): answered B (equal 30/30) -> miss; the same equal-share belief. Artifact preview/shrink-split.html rendered: measured 160/80 - weights 200:100, paid 40/20. Worked example shown, close variant asked.
- State: flexbox shrink · stage 1 (seen) · streak 0 · holes H-1, H-2, H-3, H-4, H-5 · due 1
- 2026-12-10 1/5 H-1 variant (swapped bases): answered C (first item pays) -> miss again; weight is per item (shrink x basis), row order never enters. Explanation given; H-1 parked for this session (dosed - one re-test per session), due next session.
- 2026-12-10 2/5 motion-property (asked): which property animates a slide without layout - answer pending.
- 2026-12-10 2/5 motion-property (MC): answered A (transform is composited; left/margin trigger layout) -> clean pass.
- State: motion · stage 1 (seen) · streak 1 · holes H-1, H-2, H-3, H-4, H-5 · due 1
- 2026-12-10 3/5 mount-transition (asked): toast mounted with its open class - does it fade in - answer pending.
- 2026-12-10 3/5 mount-transition (MC): answered B (transition intercepts the first frame) -> miss H-6: a transition animates a change between two computed styles; an element inserted already-open has no previous 0. Narrow question asked.
- State: motion · stage 1 (seen) · streak 0 · holes H-1, H-2, H-3, H-4, H-5, H-6 · due 1
- 2026-12-10 3/5 mount-transition narrow (asked): which insert pattern fades - answer pending.
- 2026-12-10 3/5 mount-transition narrow (MC): answered B again (both fade) -> miss; explained: on insert the first computed style is the specified one, no prior value exists; a style flush only helps by moving the class change to a later frame. Contrast probe asked.
- State: motion · stage 1 (seen) · streak 0 · holes H-1, H-2, H-3, H-4, H-5, H-6 · due 1
- 2026-12-10 3/5 mount-animation (asked): @keyframes with an explicit from - does it fade on mount - answer pending.
- 2026-12-10 3/5 mount-animation (MC): answered A (an animation carries its own from) -> correct; graded AIDED (the transition explanation preceded). H-6 stays open.
- State: motion · stage 1 (seen) · streak 0 · holes H-1, H-2, H-3, H-4, H-5, H-6 · due 1
- 2026-12-10 4/5 reduced-motion (asked): prefers-reduced-motion fallback for a slide-in - answer pending.
- 2026-12-10 4/5 reduced-motion (MC): answered A (keep the state change, drop the motion) -> clean pass.
- State: motion · stage 1 (seen) · streak 1 · holes H-1, H-2, H-3, H-4, H-5, H-6 · due 1
- 2026-12-10 5/5 interrupted-transition (asked): hover-out 50ms into a 200ms transition - answer pending.
- 2026-12-10 5/5 interrupted-transition (MC): answered B (finish, then reverse) -> miss H-7: a transition retargets from the current computed value, it never runs to completion first. Contrast question asked.
- State: motion · stage 1 (seen) · streak 0 · holes H-1, H-2, H-3, H-4, H-5, H-6, H-7 · due 1
- 2026-12-10 5/5 interrupt contrast (asked): transition version vs animation version on hover-out - answer pending.
- 2026-12-10 5/5 interrupt contrast (MC): answered C -> miss; explained: a transition retargets from the present value (a new transition to the new target), while an animation that is removed simply drops its values and snaps. H-7 stays open.
- State: motion · stage 1 (seen) · streak 0 · holes H-1, H-2, H-3, H-4, H-5, H-6, H-7 · due 1
- Session 3 closed 5/5: 2 clean passes (transform, reduced-motion), the H-1 re-test missed and parked, mount and interrupt each missed twice then explained. Clean passes this session: 2 of 8 reps.
- Reading list (session 3, motion + interaction polish) -> READING.md:
  - General: [staff] web.dev "High-performance animations" - stick to compositor-only properties; the transform/opacity section
  - General: [working] MDN "Using CSS transitions" - the transition model: retargeting on interruption, transition events
  - Specific (H-6): [quick] the double-rAF mount pattern - why a style flush precedes adding the class
  - Specific (H-6, H-7): [working] MDN "@keyframes" + "animation-fill-mode" - the animation side of the from/interruption contrast
- 2026-12-10 Session 4 open (design system + marketing page). 1/5 H-1 re-test #3 (asked): 320px row, A basis 300px shrink 1, B basis 100px shrink 1 - which item pays what share of the 80px overflow? - answer pending.
- 2026-12-10 1/5 H-1 re-test #3 (MC): answered B (equal 40/40) -> miss; shrink weight is per item: shrink × basis = A 300 vs B 100, so A pays 3/4 of 80 = 60 and B pays 20 (correct: A). H-1 stays open, due next session.
- State: flexbox shrink · stage 1 (seen) · streak 0 · holes H-1, H-2, H-3, H-4, H-5, H-6, H-7 · due 1
- 2026-12-10 2/5 H-6 re-test (contrast, asked): toast mounted already-open vs mounted closed then opened next frame - which fades? - answer pending.
- 2026-12-10 2/5 H-6 re-test (contrast MC): answered B (a transition needs a prior computed style; born-open has none) -> clean pass #1. H-6 halves, due in 2 sessions.
- State: design system · stage 1 (seen) · streak 1 · holes H-1, H-2, H-3, H-4, H-5, H-6, H-7 · due 1
- 2026-12-10 3/5 design-token (MC): answered B (one edit point; consumers follow the token) -> clean pass.
- State: design system · stage 1 (seen) · streak 2 · holes H-1, H-2, H-3, H-4, H-5, H-6, H-7 · due 1
- 2026-12-10 4/5 token-layers (asked): button references gray-700 directly instead of the semantic bg-action - what breaks? - answer pending.
- 2026-12-10 4/5 token-layers (MC): answered B (themes swap at the semantic layer; a primitive pin drops out and skips the shared decision) -> clean pass.
- State: design system · stage 2 (recognize) · streak 0 · holes H-1, H-2, H-3, H-4, H-5, H-6, H-7 · due 1
- 2026-12-10 5/5 hero-cta (asked): hero with three equal solid buttons - Start free, Book a demo, Read docs - what is wrong? - answer pending.
- 2026-12-10 Owner: options are fine early, but answers should become fully free-form as stages rise - MC only at stage 2 (recognize); stage 3+ asks open answers, stage 4+ no hints.
- 2026-12-10 5/5 hero-cta (MC): answered B (one intent per hero; primary plus demoted secondary/tertiary) -> clean pass.
- State: design system · stage 2 (recognize) · streak 1 · holes H-1, H-2, H-3, H-4, H-5, H-6, H-7 · due 1
- Session 4 closed 5/5: H-1 re-test #3 missed (stays open), H-6 clean pass #1, token, layers, hero-cta clean. Clean passes this session: 4 of 5 reps.
- 2026-12-10 Session 5 open (due queue H-1, H-2, H-3, H-4, H-5, H-7; H-6 rests until its 2-session interval). 1/5 H-1 re-test #4 (asked): 240px row, A basis 200px shrink 1, B basis 100px shrink 3 - which split of the 60px overflow? Artifact preview/shrink-reverse.html. - answer pending.
- 2026-12-10 1/5 H-1 re-test #4 (MC): answered A (A 40, B 20 - the bases' ratio) -> miss; the split is by weight = shrink × basis (A 200 vs B 300), so A pays 24 and B pays 36. Narrow contrast question asked.
- State: flexbox shrink · stage 1 (seen) · streak 0 · holes H-1, H-2, H-3, H-4, H-5, H-6, H-7 · due 1
- 2026-12-11 1/5 H-1 narrow contrast (asked): two rows, same frame and bases, only B's shrink factor differs (1 vs 3) - which quantity decides the split? Artifact: preview/shrink-contrast.html - answer pending.
- 2026-12-11 1/5 H-1 narrow contrast (MC): answered D (neither - the factors average out, both pay 30) -> miss #5; measured widths: row P 160/80, row Q 176/64 - weight = shrink × basis (row P 200 vs 100, row Q 200 vs 300). Worked example given.
- State: flexbox shrink · stage 1 (seen) · streak 0 · holes H-1, H-2, H-3, H-4, H-5, H-6, H-7 · due 1
- 2026-12-11 1/5 H-1 close variant (asked): 240px frame, A basis 200px shrink 1, B basis 100px shrink 4 - B has the smaller basis but the larger factor; which split of the 60px? Artifact: preview/shrink-reversal.html - answer pending.
- 2026-12-11 1/5 H-1 close variant (MC): answered A (basis decides: A 40, B 20) -> miss #6; measured 180/60 - weights A 200 vs B 400, A pays 20, B pays 40. H-1 rests now (dosing exhausted; 6 misses total).
- State: flexbox shrink · stage 1 (seen) · streak 0 · holes H-1, H-2, H-3, H-4, H-5, H-6, H-7 · due 1
- 2026-12-11 2/5 H-2 (asked): 260x160 flex row, justify-content: center + align-items: flex-end - which axis does each property move items on, and where do they land? Artifact: preview/justify-axis.html - answer pending.
- 2026-12-11 2/5 H-2 (MC): answered B (justify-content = main axis, align-items = cross axis) -> clean pass.
- State: flexbox · stage 1 (seen) · streak 1 · holes H-1, H-2, H-3, H-4, H-5, H-6, H-7 · due 1
- 2026-12-11 3/5 H-3 (asked): 300px row, three 40px items, justify-content: center + margin-left: auto on item 2 - who gets the 180px of free space? Artifact: preview/auto-margin.html - answer pending.
- 2026-12-11 3/5 H-3 (MC): answered A (justify-content distributes; auto margin ignored) -> miss #1.
- State: flexbox · stage 1 (seen) · streak 0 · holes H-1, H-2, H-3, H-4, H-5, H-6, H-7 · due 1
- 2026-12-11 3/5 H-3 narrow (asked): same row, only the auto margin exists - what does margin-left: auto take of the 180px, and why does that contradict "justify-content distributes and the margin is ignored"? - skipped (learner asked to switch topics); no grade, H-3 stays open.
- State: flexbox · stage 1 (seen) · streak 0 · holes H-1, H-2, H-3, H-4, H-5, H-6, H-7 · due 1
- 2026-12-11 Owner: topic switch mid-session - next exercise comes from a new topic on request (due queue still holds H-4, H-5, H-7).
- 2026-12-11 Session 6 open (no flexbox by owner request; flexbox holes H-1..H-3 parked). Plan: react-union, polymorphic-as, motion, design system, css-grid. 1/5 H-4 re-test (asked): why { icon, label } compiles against { icon } | { label } - answer pending.
- 2026-12-11 1/5 H-4 re-test new angle (asked): Loose vs Strict union - what `?: never` changes - answer pending.
- 2026-12-11 1/5 H-4 re-test (MC): answered B (`?: never` makes both optional) -> miss; optionality is not the error - the `never` type is: label: string is not assignable to never. Narrow question asked.
- State: react-union · stage 1 (seen) · streak 0 · holes H-1, H-2, H-3, H-4, H-5, H-6, H-7 · due 1
