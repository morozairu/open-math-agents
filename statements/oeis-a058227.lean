import Mathlib

/-!
# A058227: a(n) = a(n-1) + 4*n*(2^n - 1), with a(0) = 0

Source: https://oeis.org/A058227

The entry counts the edges in all simple (loopless) paths connecting any node with all
the remaining ones in optimal graphs of degree 4. It gives the sequence by the
recursion

* `a(0) = 0`,
* `a(n) = a(n-1) + 4*n*(2^n - 1)` for `n >= 1`,

and records two conjectures of Sean A. Irvine (Jul 29 2022):

* `a(n) = 4 * Sum_{k=1..n} k*(2^k - 1)`;
* `a(n) = (8*n - 8)*2^n - 2*n^2 - 2*n + 8`.

Formalization notes:
* the sequence is defined by the recursion above, which is how the entry defines it;
  the graph-theoretic origin of the numbers is not formalized here;
* the first conjecture holds for every `n >= 0`: the sum over `Finset.range (n+1)`
  starts at `k = 0`, and that term is `0`;
* the second conjecture is stated for `n >= 1` only. At `n = 0` the formula reads
  `(0 - 8) * 1 - 0 - 0 + 8`, and in `Nat` the subtraction `0 - 8` truncates to `0`,
  so the right-hand side would be `8` while `a 0 = 0`; the truncated reading is why
  the statement does not include `n = 0`.
* `a` is defined by structural recursion on `Nat`, which terminates because the
  recursive call is on `n` and not on `n + 1`.
-/

namespace OMA.S_oeis_a058227

/-- The sequence of the entry: `a 0 = 0` and `a (n+1) = a n + 4*(n+1)*(2^(n+1) - 1)`. -/
def a : ℕ → ℕ
  | 0 => 0
  | n + 1 => a n + 4 * (n + 1) * (2 ^ (n + 1) - 1)

/-- The two conjectures of the entry: the closed form as a sum, and the closed form
as an expression in `n`. The second one is stated for `n >= 1` (see the notes). -/
theorem main :
    (∀ n : ℕ, a n = 4 * ∑ k ∈ Finset.range (n + 1), k * (2 ^ k - 1)) ∧
      (∀ n : ℕ, 1 ≤ n → a n = (8 * n - 8) * 2 ^ n - 2 * n ^ 2 - 2 * n + 8) := by
  sorry

end OMA.S_oeis_a058227
