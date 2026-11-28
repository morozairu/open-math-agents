import Mathlib

/-!
# A105183: a(n) = 1 + a(n-1)*(a(n-1) + 1), with a(0)=2

Source: https://oeis.org/A105183

The entry gives the sequence by the recursion

* `a(0) = 2`,
* `a(n+1) = 1 + a(n) * (a(n) + 1)`,

and records the conjecture of Gerald McGarvey (Dec 12 2007):

* for `n > 0`, `a(n) = Sum_{k=0..n-1} a(k)^2 + n + 2`.

Formalization notes:
* the sequence is indexed from 0, as in the entry;
* the conjecture is a closed identity for the terms of the recursion, i.e. the
  sum of the squares of all earlier terms plus `n + 2` reproduces `a(n)`;
* the entry continues with an asymptotic expansion of the same sequence; only
  the identity above is formalized here.
-/

namespace OMA.S_oeis_a105183

/-- The sequence of the entry: `a 0 = 2` and `a (n+1) = 1 + a n * (a n + 1)`. -/
def a : ℕ → ℕ
  | 0 => 2
  | n + 1 => 1 + a n * (a n + 1)

/-- The conjecture of the entry: for `n > 0`, the term `a n` equals the sum of
the squares of all earlier terms, plus `n + 2`. -/
theorem main : ∀ n : ℕ, 0 < n → a n = (∑ k ∈ Finset.range n, a k ^ 2) + n + 2 := by
  sorry

end OMA.S_oeis_a105183
