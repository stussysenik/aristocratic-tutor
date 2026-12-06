/-
Even + Odd = Odd (sample Lean 4 check)

Matches the claim in examples/sample-session.md:
  Even(m) ∧ Odd(n) -> Odd(m+n)
-/

def Even (n : Nat) : Prop := ∃ k, n = 2 * k
def Odd  (n : Nat) : Prop := ∃ k, n = 2 * k + 1

theorem even_add_odd {m n : Nat} (hm : Even m) (hn : Odd n) : Odd (m + n) := by
  rcases hm with ⟨k, rfl⟩
  rcases hn with ⟨j, rfl⟩
  refine ⟨k + j, ?_⟩
  omega
