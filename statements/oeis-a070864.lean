import Mathlib

/-!
# A070864: a(n) = 2 + a(n - a(n-1)), with a(1) = a(2) = 1

Source: https://oeis.org/A070864

The sequence is defined by

* `a(1) = a(2) = 1`,
* `a(n) = 2 + a(n - a(n-1))` for `n > 2`,

which is the Hofstadter-like recursion of the entry; its first values are
`1, 1, 3, 3, 3, 5, 3, 5, 5, 5, 7, 5, 7, 7, 7, 9, ...`.

Conjecture (stated in the entry): for `n > 2` let `k = floor(sqrt(n+1)) - 1` and
`d = n - k(k+2)`. Then, if `d` is `0`, `1` or `2`, or `d = 0 mod 2`, one has
`a(n) = 2k+1`; otherwise `a(n) = 2k+3`. Equivalently `a(n) ~ floor(sqrt(n+1))`.

Formalization notes:
* `a` is indexed as in the entry (`a 1 = a 2 = 1`); `a 0` is a dummy value and is
  never used by the statement, which only concerns `n > 2`.
* The recursion is well founded: `a n >= 1` for all `n`, hence `n - a (n-1) < n`.
  The definition below therefore returns a proof of positivity together with the
  value, which is what makes the strong recursion go through.
* `Nat.sqrt` is the integer square root, so `Nat.sqrt (n+1) = floor(sqrt(n+1))`.
-/

namespace OMA.S_oeis_a070864

/-- The sequence of the entry: `a 1 = a 2 = 1` and `a n = 2 + a (n - a (n-1))` for `n > 2`.
Carrying the proof `1 ≤ a n` along makes the recursion well founded. -/
def a : ℕ → ℕ :=
  let aux : ∀ n : ℕ, {x : ℕ // 1 ≤ x} :=
    fun n => Nat.strongRecOn n (motive := fun _ => {x : ℕ // 1 ≤ x}) (fun n ih => by
      match n with
      | 0 => ⟨1, by omega⟩
      | 1 => ⟨1, by omega⟩
      | 2 => ⟨1, by omega⟩
      | k + 3 =>
          let p : {x : ℕ // 1 ≤ x} := ih (k + 2) (by omega)
          have hp : 1 ≤ p.val := p.property
          let q : {x : ℕ // 1 ≤ x} := ih (k + 3 - p.val) (by omega)
          ⟨2 + q.val, by omega⟩)
    (aux n).val

/-- The conjecture of the entry: `a n` is `2k+1` or `2k+3` according to the residue
class of `d = n - k(k+2)`, where `k = floor(sqrt(n+1)) - 1`. -/
theorem main : ∀ n : ℕ, 3 ≤ n →
    let k : ℕ := Nat.sqrt (n + 1) - 1
    let d : ℕ := n - k * (k + 2)
    ((d ≤ 2 ∨ d % 2 = 0) → a n = 2 * k + 1) ∧
      ((¬ (d ≤ 2) ∧ d % 2 ≠ 0) → a n = 2 * k + 3) := by
  sorry

end OMA.S_oeis_a070864
