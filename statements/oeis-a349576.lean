import Mathlib

/-!
# A349576: a(1) = 1, a(2) = 5; a(n) = (a(n-1) + a(n-2))/gcd(a(n-1), a(n-2)) + 1

Source: https://oeis.org/A349576

The entry gives the sequence by the recursion

* `a(1) = 1`, `a(2) = 5`,
* `a(n) = (a(n-1) + a(n-2)) / gcd(a(n-1), a(n-2)) + 1` for `n > 2`,

and records the conjecture of the entry:

* this sequence is **not periodic** (the analogous sequences starting from
  `a(2) = 1, 2, 3, 4` are periodic).

Formalization notes:
* the sequence is indexed from 0 here: `a 0 = 1`, `a 1 = 5`, and
  `a (n+2) = (a (n+1) + a n) / gcd(a (n+1), a n) + 1` for `n >= 0`;
* the division is exact: `gcd(a (n+1), a n)` divides both summands, hence their
  sum, so the truncated division of `Nat` is the intended one;
* "not periodic" is read as: there is no positive period `p` with
  `a (n+p) = a n` for all `n`.
-/

namespace OMA.S_oeis_a349576

/-- The sequence of the entry: `a 0 = 1`, `a 1 = 5`,
`a (n+2) = (a (n+1) + a n) / gcd(a (n+1), a n) + 1`. -/
def a : ℕ → ℕ
  | 0 => 1
  | 1 => 5
  | n + 2 => (a (n + 1) + a n) / Nat.gcd (a (n + 1)) (a n) + 1

/-- The conjecture of the entry: the sequence is not periodic. -/
theorem main : ¬ ∃ p : ℕ, 0 < p ∧ ∀ n : ℕ, a (n + p) = a n := by
  sorry

end OMA.S_oeis_a349576
