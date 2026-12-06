# Sample Session — Parity (Even + Odd)

**Session:** `aristocratic-tutor-sample-parity-2026-12-06`  
**Mode:** Socratic math tutor (LaTeX-first, optional Lean check)  
**Claim status:** ✅ Lean-checked (`examples/even_odd.lean`)

---

## Setup

**Topic map (mini):**
- [ ] definitions: even/odd
- [ ] proof shape: witness $k$
- [ ] closure: even + odd

**Tutor:** Before we prove anything — what does it *mean* for a number to be even? Don't give a formula yet; give the idea.

> *Learner:* "It can be split into two equal whole parts."

**Tutor:** Good. Now make that idea precise.

## Definitions

**Definition (even).** An integer $n$ is *even* if there exists an integer $k$ such that
$$
n = 2k.
$$

**Definition (odd).** An integer $n$ is *odd* if there exists an integer $k$ such that
$$
n = 2k + 1.
$$

**Intuition.** Even means "exactly $k$ pairs"; odd means "exactly $k$ pairs, plus one left over."

## Theorem

**Theorem (even + odd is odd).** For integers $m,n$,
$$
\operatorname{Even}(m) \land \operatorname{Odd}(n) \implies \operatorname{Odd}(m+n).
$$

**Check (Socratic).** If $m=2k$ and $n=2j+1$, what single number should be the witness for $m+n$?

> *Learner:* "$k+j$?"

**Tutor:** Test it — plug $k+j$ into the odd form $2(\,\cdot\,)+1$.

## Proof (step-by-step)

Given $m = 2k$ and $n = 2j + 1$:

$$
\begin{aligned}
m+n &= 2k + (2j+1) \\
    &= 2k + 2j + 1 \\
    &= 2(k+j) + 1.
\end{aligned}
$$

Since $k+j$ is an integer, this is exactly the odd form with witness $k+j$.

$$
\therefore\; \operatorname{Odd}(m+n). \quad \square
$$

## Lean verification (optional lane)

The same claim, machine-checked in Lean 4:

```lean
def Even (n : Nat) : Prop := ∃ k, n = 2 * k
def Odd  (n : Nat) : Prop := ∃ k, n = 2 * k + 1

theorem even_add_odd {m n : Nat} (hm : Even m) (hn : Odd n) : Odd (m + n) := by
  rcases hm with ⟨k, rfl⟩
  rcases hn with ⟨j, rfl⟩
  refine ⟨k + j, ?_⟩
  omega
```

Run:

```sh
./scripts/verify-lean.sh examples/even_odd.lean
# LEAN_OK: examples/even_odd.lean
```

**Status:** ✅ Lean-checked (Lean 4.36.0, core; no Mathlib needed).

## Holes / notes

- **Hole (common).** "Even means divisible by 2" -> correct, but for proofs prefer the *witness* form $n=2k$ because it gives you $k$ to compute with.
- **Edge check.** Does this hold when $m=0$? $0=2\cdot 0$ is even, so yes: $0 + (2j+1)=2j+1$.

## Next check

**Check.** Can you state and prove the analogous claim: $\operatorname{Odd}(m)\land \operatorname{Odd}(n)\implies \operatorname{Even}(m+n)$? (Give the witness.)
