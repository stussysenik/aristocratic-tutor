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
