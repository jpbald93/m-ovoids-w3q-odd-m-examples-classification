import Mathlib.Tactic
import Mathlib.Data.Finset.Card
import Mathlib.GroupTheory.PGroup
import Mathlib.GroupTheory.GroupAction.FixedPoints

/-!
# `MOvoidB.Orbit`: the orbit congruence (Lemma 3.1, core)

If a cyclic group of prime order `p` acts on a finite type `X` by a permutation `σ`
(`σ ^ p = 1`) and `A` is a `σ`-invariant finset, then `|A| ≡ |A ∩ Fix σ| (mod p)`.
This is Lemma 3.1 in the form in which the paper uses it (orders `2`, `p`, `r` are prime):
on a fixed line the points not fixed by `σ` fall into orbits of length `p`.
-/

open Finset
open scoped BigOperators

namespace MOvoidB

/-- If `A` is invariant under `σ` and `σ ^ p = 1` (`p ≥ 1`), then `A` is invariant under `σ⁻¹`. -/
lemma inv_mem_of_mem {X : Type*} {p : ℕ} (hp : 0 < p) (σ : Equiv.Perm X) (hσ : σ ^ p = 1)
    (A : Finset X) (hA : ∀ x ∈ A, σ x ∈ A) {x : X} (hx : x ∈ A) : σ.symm x ∈ A := by
  have hsymm : (σ.symm : Equiv.Perm X) = σ ^ (p - 1) := by
    have h1 : σ ^ (p - 1) = σ.symm := by
      have := eq_inv_of_mul_eq_one_right (a := σ) (b := σ ^ (p - 1))
        (by rw [← pow_succ', Nat.sub_add_cancel hp, hσ])
      simpa using this
    exact h1.symm
  rw [hsymm]
  have hpow : ∀ m : ℕ, ∀ y ∈ A, (σ ^ m) y ∈ A := by
    intro m
    induction m with
    | zero => intro y hy; simpa using hy
    | succ k ih =>
      intro y hy
      rw [pow_succ, Equiv.Perm.mul_apply]
      exact ih (σ y) (hA y hy)
  exact hpow (p - 1) x hx

/-- Lemma 3.1, core.  A cyclic group of prime order `p` acting on a finite type `X`:
for a `σ`-invariant finset `A`, `|A| ≡ |A ∩ Fix σ| (mod p)`. -/
theorem card_modEq_fixed {X : Type} [Fintype X] [DecidableEq X] (p : ℕ) [Fact p.Prime]
    (σ : Equiv.Perm X) (hσ : σ ^ p = 1) (A : Finset X) (hA : ∀ x ∈ A, σ x ∈ A) :
    (A.filter (fun x => σ x = x)).card ≡ A.card [MOD p] := by
  classical
  have hp : 0 < p := (Fact.out : p.Prime).pos
  have hAinv : ∀ x, x ∈ A → σ.symm x ∈ A := fun x hx => inv_mem_of_mem hp σ hσ A hA hx
  -- the permutation induced by `σ` on the subtype `A`
  have hPA : ∀ x : X, (σ x ∈ A) ↔ (x ∈ A) := by
    intro x
    constructor
    · intro hx
      have := hAinv (σ x) hx
      rwa [Equiv.symm_apply_apply] at this
    · exact fun hx => hA x hx
  set σA : Equiv.Perm {x // x ∈ A} := σ.subtypePerm hPA with hσAdef
  have hσAp : σA ^ p = 1 := by
    apply Equiv.ext
    intro x
    apply Subtype.ext
    have h1 : (⇑(σA ^ p)) x = (⇑σA)^[p] x := rfl
    rw [show (⇑(σA ^ p)) x = σA^[p] x from rfl]
    -- (σA)^[p] x = x because σA is the restriction of σ and σ^p = 1
    have : ∀ n : ℕ, ((σA ^ n) x).1 = (σ ^ n) x.1 := by
      intro n
      induction n with
      | zero => rfl
      | succ k ih =>
        rw [pow_succ', Equiv.Perm.mul_apply]
        -- (σA * σA^k) x = σA ((σA^k) x)
        show σ (((σA ^ k) x).1) = (σ ^ (k + 1)) x.1
        rw [ih, pow_succ', Equiv.Perm.mul_apply]
    have h2 := this p
    rw [hσ] at h2
    exact h2
  set Z : Subgroup (Equiv.Perm {x // x ∈ A}) := Subgroup.zpowers σA
  have hZ : IsPGroup p Z := by
    rw [IsPGroup.iff_orderOf]
    intro g
    have hg : ((g : Equiv.Perm {x // x ∈ A})) ^ p = 1 := by
      obtain ⟨k, hk⟩ := Subgroup.mem_zpowers_iff.mp g.2
      have hk' : σA ^ k = (g : Equiv.Perm {x // x ∈ A}) := hk
      rw [← hk']
      rw [← zpow_natCast]
      rw [← zpow_mul, mul_comm]
      rw [zpow_mul]
      have h1 : σA ^ (p : ℤ) = 1 := by rw [zpow_natCast, hσAp]
      rw [h1, one_zpow]
    have hgZ : g ^ p = 1 := by
      apply Subtype.ext
      simpa using hg
    have hdvd : orderOf g ∣ p := orderOf_dvd_of_pow_eq_one hgZ
    rcases (Nat.dvd_prime (Fact.out : p.Prime)).mp hdvd with h1 | hp'
    · exact ⟨0, by simp [h1]⟩
    · exact ⟨1, by simp [hp']⟩
  have hcong := hZ.card_modEq_card_fixedPoints {x // x ∈ A}
  -- rewrite both sides
  have hL : Nat.card {x // x ∈ A} = A.card := by
    rw [Nat.card_eq_fintype_card, Fintype.card_coe]
  have hfix : ∀ (x : {x // x ∈ A}), (x : {x // x ∈ A}) ∈ MulAction.fixedPoints Z {x // x ∈ A} ↔
      σ x.1 = x.1 := by
    intro x
    rw [MulAction.mem_fixedPoints]
    constructor
    · intro h
      have hx := h ⟨σA, Subgroup.mem_zpowers σA⟩
      have hv : (σA x).1 = x.1 := congrArg Subtype.val hx
      rw [hσAdef, Equiv.Perm.subtypePerm_apply] at hv
      exact hv
    · intro h g
      have hx : σA x = x := by
        apply Subtype.ext
        rw [hσAdef, Equiv.Perm.subtypePerm_apply]
        exact h
      have hmem : σA ∈ MulAction.stabilizer (Equiv.Perm {x // x ∈ A}) x := by
        rw [MulAction.mem_stabilizer_iff]
        exact hx
      have hle : Z ≤ MulAction.stabilizer (Equiv.Perm {x // x ∈ A}) x :=
        Subgroup.zpowers_le.mpr hmem
      have hg : (g : Equiv.Perm {x // x ∈ A}) ∈
          MulAction.stabilizer (Equiv.Perm {x // x ∈ A}) x := hle g.2
      rw [MulAction.mem_stabilizer_iff] at hg
      exact hg
  have hR : Nat.card (MulAction.fixedPoints Z {x // x ∈ A}) =
      (A.filter (fun x => σ x = x)).card := by
    rw [Nat.card_eq_fintype_card]
    have e : MulAction.fixedPoints Z {x // x ∈ A} ≃ {x : X // x ∈ A ∧ σ x = x} :=
      { toFun := fun z => ⟨z.1.1, z.1.2, (hfix z.1).mp z.2⟩
        invFun := fun x => ⟨⟨x.1, x.2.1⟩, (hfix ⟨x.1, x.2.1⟩).mpr x.2.2⟩
        left_inv := fun z => by rfl
        right_inv := fun x => by rfl }
    rw [Fintype.card_congr e]
    rw [Fintype.card_subtype]
    congr 1
    ext x
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  rw [hL, hR] at hcong
  exact hcong.symm

end MOvoidB
