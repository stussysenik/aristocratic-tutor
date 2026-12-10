# Aristocratic Tutor

Socratic tutoring in the terminal, with a learning loop that remembers what you forget.

## Goal

This repo is the substrate of an automated learning loop:

- Learn - a Socratic tutor session on any topic (math, design engineering, looped transformers, frontend interviews).
- Log - every turn lands in `LEARNING.md`: what was asked, what was answered, what stayed unclear.
- Remember - the log tracks holes in understanding, so we know when we forgot what.
- Review - notes are shaped into card-ready Q/A pairs for spaced repetition.
- One-click - eventually a single command turns a session into an Anki deck.

The companion repo is `anki-zero-to-hero` (stussysenik/anki-zero-to-hero): prompt + topic -> genanki build script -> `.apkg`.

## Files

- `SKILL.md` - tutoring contract: LaTeX-first math, Socratic loop, structured blocks, optional Lean 4 verification lane.
- `scripts/verify-lean.sh` - typechecks a Lean 4 snippet (`LEAN_OK` on success).
- `examples/sample-session.md` - sample math session (pretty LaTeX + proof + Lean-checked claim).
- `examples/even_odd.lean` - the Lean 4 snippet checked by the sample.
- `LEARNING.md` - session log / holes in understanding (append-only).
- `JOURNAL.md` - dated record of why each change was made.

## Use

1. Load `SKILL.md` as the math-tutor contract (with `socratic-tutor` behavior).
2. Teach in LaTeX blocks; log holes in `LEARNING.md`.
3. For a formalizable claim:

```sh
./scripts/verify-lean.sh examples/even_odd.lean
```

Requires `lean` (Lean 4; elan). This workspace was checked with Lean 4.36.0.


## Development environment (Nix)

Pinned toolchain via [`flake.nix`](./flake.nix); dependencies still come from the language package manager.

```sh
nix develop    # enter the shell
direnv allow   # optional: auto-load on cd (needs direnv)
```
