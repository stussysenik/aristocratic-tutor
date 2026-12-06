# Aristocratic Tutor

Small Socratic math-tutor scaffold (Thetawise-like shape, local/agent-first).

- `SKILL.md` — tutoring contract: LaTeX-first math, Socratic loop, structured blocks, optional Lean 4 verification lane.
- `scripts/verify-lean.sh` — typechecks a Lean 4 snippet (`LEAN_OK` on success).
- `examples/sample-session.md` — sample math session (pretty LaTeX + proof + Lean-checked claim).
- `examples/even_odd.lean` — the Lean 4 snippet checked by the sample.
- `LEARNING.md` — session log / holes in understanding (append-only).

## Use

1. Load `SKILL.md` as the math-tutor contract (with `socratic-tutor` behavior).
2. Teach in LaTeX blocks; log holes in `LEARNING.md`.
3. For a formalizable claim:

```sh
./scripts/verify-lean.sh examples/even_odd.lean
```

Requires `lean` (Lean 4; elan). This workspace was checked with Lean 4.36.0.
