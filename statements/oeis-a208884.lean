import Mathlib.Data.Nat.Factorization.Basic

/-!
# A208884: a(n) = (a(n-1) + n)/2^k, where 2^k is the largest power of 2 dividing a(n-1) + n, for n>1 with a(1)=1

Source: https://oeis.org/A208884

The entry gives the sequence by the recursion

* `a(1) = 1`,
* `a(n) = (a(n-1) + n) / 2^k` for `n > 1`, where `2^k` is the largest power of
  two dividing `a(n-1) + n`,

and records the conjecture of the entry:

* for any given odd number `m`, there is an index `nmax` such that every odd
  number `<= m` occurs among the terms `a(n)` with `n <= nmax`.

Formalization notes:
* the sequence is indexed from 0 here: `a 0 = 1`, and for `n >= 0`
  `a (n+1) = (a n + (n+1)) / 2^k`, where `2^k` is the largest power of two
  dividing `a n + (n+1)`;
* the exponent `k` is the exponent of `2` in `a n + (n+1)`, written
  `(a n + (n+1)).factorization 2`, the same idiom the platform uses for the
  prime exponents elsewhere (`Nat.factorization`);
* the first terms are `1, 3, 3, 7, 3, 9, 1, 9, 9, 19, 15, 27, 5, ...`;
* the conjecture is stated as it is in the entry: every odd number up to `m`
  occurs, but not necessarily among the first `nmax` terms for a bound that is
  independent of `m`; the statement asks for an `nmax` that works for the given
  `m`.
-/

namespace OMA.S_oeis_a208884

/-- The sequence of the entry: `a 0 = 1`, and `a (n+1)` is `a n + (n+1)` divided by
the largest power of two dividing `a n + (n+1)`. -/
def a : ℕ → ℕ
  | 0 => 1
  | n + 1 => (a n + (n + 1)) / 2 ^ (a n + (n + 1)).factorization 2

/-- The conjecture of the entry: for every odd `m` there is a bound `nmax` such that
all odd numbers up to `m` occur among the first `nmax` terms. -/
theorem main : ∀ m : ℕ, Odd m → ∃ nmax : ℕ, ∀ q : ℕ, Odd q → q ≤ m →
    ∃ n : ℕ, n ≤ nmax ∧ a n = q := by
  sorry

end OMA.S_oeis_a208884
