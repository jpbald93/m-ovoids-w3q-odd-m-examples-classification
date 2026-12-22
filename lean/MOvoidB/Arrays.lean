import Mathlib.Tactic

/-!
# `MOvoidB.Arrays`: the array model of Proposition 9.1, counting part

The `H`-invariant sets of the model of Proposition 9.1 are arrays of zeros and ones with
`q+1` rows and `2(q-1)` columns: `a i` (points of `ℓ1`), `b e` (the two half-orbits of `ℓ2`),
and `t i c` (the half-conics).  The row equations (lines joining `ℓ1` to `ℓ2`) read

  `a i + b e + Σ_{c ≡ e - i (mod 2)} t i c = m`   for all `i ∈ Z_{q+1}`, `e ∈ Z_2`.

Proved here:
* `array_row_total`: `Σ_c t i c + 2 a i + b 0 + b 1 = 2m` for every row;
* `array_total_size`: the total number of points of an `H`-invariant set given by an array
  obeying the row equations, with `σ = Σ a + (q+1)/2 (b0+b1) = 2m`, is `m(q²+1)`.
-/

open Finset
open scoped BigOperators

namespace MOvoidB
namespace Arrays

/-- Sum of `f c` over the columns `c` of parity `p`. -/
def colSum {N : ℕ} (f : Fin N → ℕ) (p : ℕ) : ℕ :=
  ∑ c : Fin N, (if c.val % 2 = p then f c else 0)

/-- The two parity classes (`p` and `(p+1) % 2`, `p ≤ 1`) split the columns. -/
lemma colSum_split {N : ℕ} (_hN : 0 < N) (f : Fin N → ℕ) (p : ℕ) (hp : p ≤ 1) :
    colSum f p + colSum f ((p + 1) % 2) = ∑ c : Fin N, f c := by
  unfold colSum
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl (fun c _ => ?_)
  have hc : c.val % 2 ≤ 1 := by omega
  by_cases h : c.val % 2 = p
  · rw [if_pos h, if_neg (by omega)]; omega
  · rw [if_neg h, if_pos (by omega)]; omega

/-- The row equation of the model of Proposition 9.1. -/
def RowEq (q m : ℕ) (a : Fin (q + 1) → ℕ) (b : Fin 2 → ℕ)
    (t : Fin (q + 1) → Fin (2 * (q - 1)) → ℕ) : Prop :=
  ∀ (i : Fin (q + 1)) (e : Fin 2),
    a i + b e + colSum (t i) ((e.val + i.val) % 2) = m

/-- Summing the two row equations of one row: `Σ_c t i c + 2 a i + b 0 + b 1 = 2m`. -/
theorem array_row_total {q m : ℕ} (hq : 2 ≤ q) {a : Fin (q + 1) → ℕ} {b : Fin 2 → ℕ}
    {t : Fin (q + 1) → Fin (2 * (q - 1)) → ℕ} (h : RowEq q m a b t) (i : Fin (q + 1)) :
    (∑ c : Fin (2 * (q - 1)), t i c) + 2 * a i + b 0 + b 1 = 2 * m := by
  classical
  have h0 := h i 0
  have h1 := h i 1
  have e0 : ((0 : Fin 2).val + i.val) % 2 = i.val % 2 := by simp
  have e1 : ((1 : Fin 2).val + i.val) % 2 = (i.val % 2 + 1) % 2 := by
    simp only [Fin.val_one]; omega
  rw [e0] at h0
  rw [e1] at h1
  have hs := colSum_split (N := 2 * (q - 1)) (by omega) (t i) (i.val % 2) (by omega)
  omega

/-- Total size of the set given by an array: `σ = Σ a + X (b0 + b1) = 2m` (points of `ℓ1`
and `ℓ2`) and the row equations give `|O| = m(q²+1)` when `2X = q+1`. -/
theorem array_total_size {q m X : ℕ} {a : Fin (q + 1) → ℕ} {b : Fin 2 → ℕ}
    {t : Fin (q + 1) → Fin (2 * (q - 1)) → ℕ}
    (hX : 2 * X = q + 1) (hσ : (∑ i, a i) + X * (b 0 + b 1) = 2 * m)
    (hrow : ∀ i, (∑ c : Fin (2 * (q - 1)), t i c) + 2 * a i + b 0 + b 1 = 2 * m) :
    (∑ i, a i) + X * (b 0 + b 1) + X * (∑ i, ∑ c : Fin (2 * (q - 1)), t i c) = m * (q * q + 1) := by
  classical
  set A := ∑ i, a i with hA_def
  set T := ∑ i, ∑ c : Fin (2 * (q - 1)), t i c with hT_def
  have hs1 : (∑ i : Fin (q + 1),
      ((∑ c : Fin (2 * (q - 1)), t i c) + 2 * a i + b 0 + b 1)) = 2 * m * (q + 1) := by
    rw [Finset.sum_congr rfl (fun i _ => hrow i)]
    rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, smul_eq_mul, mul_comm]
  have hs2 : (∑ i : Fin (q + 1),
      ((∑ c : Fin (2 * (q - 1)), t i c) + 2 * a i + b 0 + b 1)) =
      T + 2 * A + (q + 1) * (b 0 + b 1) := by
    simp only [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
      smul_eq_mul, ← Finset.mul_sum, ← hT_def, ← hA_def]
    rw [mul_add]; ring
  have hsum : T + 2 * A + (q + 1) * (b 0 + b 1) = 2 * m * (q + 1) := hs2.symm.trans hs1
  have hAZ : (A : ℤ) + X * ((b 0 + b 1 : ℕ) : ℤ) = 2 * m := by exact_mod_cast hσ
  have hXZ : (2 : ℤ) * X = q + 1 := by exact_mod_cast hX
  have hsumZ : (T : ℤ) + 2 * (A : ℤ) + (q + 1) * ((b 0 + b 1 : ℕ) : ℤ) =
      2 * m * (q + 1) := by exact_mod_cast hsum
  have hT' : (T : ℤ) = 2 * (m : ℤ) * ((q : ℤ) - 1) := by
    nlinarith [hAZ, hXZ, hsumZ]
  have hgoal : (A : ℤ) + X * ((b 0 + b 1 : ℕ) : ℤ) + X * (T : ℤ) = (m : ℤ) * (q * q + 1) := by
    rw [hT']
    nlinarith [hAZ, hXZ]
  exact_mod_cast hgoal

end Arrays
end MOvoidB
