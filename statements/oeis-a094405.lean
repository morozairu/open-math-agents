import Mathlib

/-!
# A094405: a(1) = 1; a(n) = (sum of previous terms) mod n

Source: https://oeis.org/A094405

The entry gives the sequence by the recursion

* `a(1) = 1`,
* `a(n) = (a(1) + a(2) + ... + a(n-1)) mod n` for `n >= 2`,

and records the conjecture of the entry:

* for **any** seed `a(1)`, the sequence "a(n) = (sum of previous terms) mod n"
  ends with a repeating constant — i.e. it is eventually constant.

The submitter reports the conjecture verified for the seeds `a(1) = 1, ..., 941`.

Formalization notes:
* the sequence is indexed from 0 here, so the seed is `a 0` and the recursion is
  `a (n+1) = (a 0 + ... + a n) mod (n+1)` for `n >= 0`;
* the seed is a parameter, as in the conjecture ("for any seed");
* "ends with repeating constant" is read as *eventually constant*: there is an
  index `N` from which on, consecutive terms are equal. The entry does not
  claim which value the sequence settles at, so neither does this statement.
-/

namespace OMA.S_oeis_a094405

/-- The sequence of the entry, with the seed as a parameter: `a seed 0 = seed` and
`a seed (n+1) = (a seed 0 + ... + a seed n) mod (n+1)`.

The recursion is not structural (the sum ranges over all earlier terms), so it is
defined by strong recursion. The running sum is carried along in a pair with the
value, which keeps the definition free of any appeal to a minimum. -/
noncomputable def a (seed : ℕ) : ℕ → ℕ := fun n =>
  (Nat.strongRecOn n (motive := fun _ => ℕ × ℕ) (fun n ih => match n with
    | 0 => (seed, seed)
    | n + 1 =>
        let p := ih n (by omega)
        let v := p.2 % (n + 2)
        (v, p.2 + v))).1

/-- The conjecture of the entry: for every seed, the sequence is eventually constant. -/
theorem main : ∀ seed : ℕ, ∃ N : ℕ, ∀ n : ℕ, N ≤ n → a seed n = a seed (n + 1) := by
  sorry

end OMA.S_oeis_a094405
