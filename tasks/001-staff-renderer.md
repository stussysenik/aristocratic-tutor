# Task 001 - Staff renderer

## Problem
Unicode staff lines in monospace misalign: notes can't sit precisely on lines or spaces, so the music lessons lack a trustworthy 2D surface.

## Goal
A tiny no-dependency renderer: a note line goes in, a staff SVG comes out, shown through the existing preview pipeline.

## Input
One-line note syntax: `E4:q F4:e G4:h | C5:w` (pitch:duration, `|` optional bar line).

## Output
- `preview/staff.svg` by default, rendered with `./scripts/preview.sh`
- Optional unicode fallback with column-exact alignment

## Rules
- Treble clef first; bass clef behind the same interface
- Ledger lines above and below the staff
- Accidentals from the name: `F#4`, `Bb4`, `En4` -> ♯ ♭ ♮
- Pitch -> staff position is a pure function with tests

## Acceptance
- C4 through C6 render on the correct line or space; a test asserts each y position
- The monospace fallback aligns on every column (no drift)
- Under 100 LOC per file, zero dependencies
