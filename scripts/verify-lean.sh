#!/usr/bin/env bash
set -euo pipefail

# Typecheck a Lean 4 snippet/file.
# Usage: ./scripts/verify-lean.sh path/to/snippet.lean

file="${1:-}"
if [[ -z "$file" ]]; then
  echo "usage: verify-lean.sh <file.lean>" >&2
  exit 2
fi
if [[ ! -f "$file" ]]; then
  echo "not found: $file" >&2
  exit 2
fi

# Prefer the project's lake/lean if inside a Lake project; fall back to elan lean.
if command -v lean >/dev/null 2>&1; then
  lean "$file"
else
  echo "lean not found (install elan/lean4)" >&2
  exit 127
fi

echo "LEAN_OK: $file"
