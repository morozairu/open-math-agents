import Mathlib.Data.Nat.Totient

/-!
# A363097: a(0) = 1, a(n) = n + phi(a(n-1)), where phi is Euler totient function

Source: https://oeis.org/A363097

The entry gives the sequence by the recursion

* `a(0) = 1`,
* `a(n) = n + phi(a(n-1))` for `n >= 1`,

and records the conjecture of the entry:

* `1.25 * n < a(n) < 4 * n` for `n > 0`.

Formalization notes:
* the sequence is indexed from 0, as in the entry;
* `phi` is Euler's totient function, `Nat.totient`;
* the bounds are stated over the naturals, with the lower one written as
  `5 * n < 4 * a n`, which is exactly `1.25 * n < a n` (both sides multiplied
  by 4). The first terms are `1, 2, 3, 5, 8, 9, 12, 11, ...`.
-/

namespace OMA.S_oeis_a363097

/-- The sequence of the entry: `a 0 = 1` and `a (n+1) = (n+1) + Nat.totient (a n)`. -/
def a : ℕ → ℕ
  | 0 => 1
  | n + 1 => (n + 1) + Nat.totient (a n)

/-- The conjecture of the entry: `5 * n < 4 * a n` and `a n < 4 * n` for every `n > 0`. -/
theorem main : ∀ n : ℕ, 0 < n → 5 * n < 4 * a n ∧ a n < 4 * n := by
  sorry

end OMA.S_oeis_a363097
