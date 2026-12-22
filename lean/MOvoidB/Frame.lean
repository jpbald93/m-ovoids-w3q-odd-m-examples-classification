import Mathlib.Tactic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Finset.Card
import Mathlib.GroupTheory.PGroup

/-!
# `MOvoidB.Frame`: the counting frame for m-ovoids of W(3,q)

An abstract finite generalized quadrangle of order `(q,q)` (the incidence axioms of a
symplectic quadrangle) together with a family of hyperbolic lines closed under a polarity, with
the standard counting axioms as structure fields.

Proved here:
* `ovoid_size`: an m-ovoid has `m * (q^2 + 1)` points;
* `nP_eq`: Lemma 2.1(a), `n_P = m(q+1) - q χ(P)`;
* `hyp_sum`: Lemma 2.1(b), `|H ∩ O| + |H^⊥ ∩ O| = 2m` for a hyperbolic line `H`;
* Lemma 3.1 in the cyclic prime-order form used in the paper is proved in `Orbit.lean`
  (`card_modEq_fixed`).
-/

open Finset
open scoped BigOperators

namespace MOvoidB

/-- A finite generalized quadrangle of order `(q,q)` (points, totally isotropic lines,
collinearity, the GQ axioms) with a set `Hyp` of hyperbolic lines, each a `(q+1)`-set of
pairwise non-collinear points, and a polarity `polar` on them. -/
structure Frame (q : ℕ) where
  hq : 2 ≤ q
  Pt : Type
  Line : Type
  Hyp : Type
  ptFintype : Fintype Pt
  lineFintype : Fintype Line
  hypFintype : Fintype Hyp
  ptDecEq : DecidableEq Pt
  lineDecEq : DecidableEq Line
  hypDecEq : DecidableEq Hyp
  on : Pt → Line → Prop
  onDec : DecidableRel on
  n_ptsOnLine : ∀ l, (univ.filter (fun P => on P l)).card = q + 1
  n_linesThrough : ∀ P, (univ.filter (fun l => on P l)).card = q + 1
  col : Pt → Pt → Prop
  colDec : DecidableRel col
  col_iff : ∀ P Q, col P Q ↔ ∃ l, on P l ∧ on Q l
  col_self : ∀ P, col P P
  unique_line : ∀ P Q, P ≠ Q → col P Q → ∃! l, on P l ∧ on Q l
  gq_axiom : ∀ P l, ¬ on P l → ∃! Q, on Q l ∧ col P Q
  card_pt : Fintype.card Pt = (q + 1) * (q * q + 1)
  card_line : Fintype.card Line = (q + 1) * (q * q + 1)
  hypPts : Hyp → Finset Pt
  hyp_card : ∀ H, (hypPts H).card = q + 1
  hyp_noncol : ∀ H {X Y}, X ∈ hypPts H → Y ∈ hypPts H → X ≠ Y → ¬ col X Y
  polar : Hyp → Hyp
  polar_invol : ∀ H, polar (polar H) = H
  polar_disjoint : ∀ H, Disjoint (hypPts H) (hypPts (polar H))
  polar_mem : ∀ H (Y : Pt), Y ∈ hypPts (polar H) ↔ ∀ X ∈ hypPts H, col X Y
  hyp_dichotomy : ∀ H (Y : Pt), Y ∈ hypPts (polar H) ∨ ∃! X ∈ hypPts H, col X Y

attribute [instance] Frame.ptFintype Frame.lineFintype Frame.hypFintype
  Frame.ptDecEq Frame.lineDecEq Frame.hypDecEq Frame.onDec Frame.colDec

namespace Frame

variable {q : ℕ} (G : Frame q)

/-- The points of a totally isotropic line. -/
def linePts (l : G.Line) : Finset G.Pt := univ.filter (fun P => G.on P l)

/-- The lines through a point. -/
def linesThrough (P : G.Pt) : Finset G.Line := univ.filter (fun l => G.on P l)

/-- `P^⊥`, the set of points collinear with `P` (including `P`). -/
def colPts (P : G.Pt) : Finset G.Pt := univ.filter (fun Q => G.col P Q)

/-- An m-ovoid: every totally isotropic line meets `O` in exactly `m` points. -/
def IsMOvoid (m : ℕ) (O : Finset G.Pt) : Prop := ∀ l, (O ∩ G.linePts l).card = m

lemma mem_linePts {l : G.Line} {P : G.Pt} : P ∈ G.linePts l ↔ G.on P l := by
  simp [linePts]

lemma mem_linesThrough {P : G.Pt} {l : G.Line} : l ∈ G.linesThrough P ↔ G.on P l := by
  simp [linesThrough]

lemma mem_colPts {P Q : G.Pt} : Q ∈ G.colPts P ↔ G.col P Q := by
  simp [colPts]

lemma mem_erase_inter (O : Finset G.Pt) (l : G.Line) (P Q : G.Pt) :
    Q ∈ (O ∩ G.linePts l).erase P ↔ Q ≠ P ∧ Q ∈ O ∧ G.on Q l := by
  simp only [Finset.mem_erase, Finset.mem_inter, mem_linePts]

lemma linePts_card (l : G.Line) : (G.linePts l).card = q + 1 := G.n_ptsOnLine l
lemma linesThrough_card (P : G.Pt) : (G.linesThrough P).card = q + 1 := G.n_linesThrough P

/-- A line through `P` meets `O` in exactly `m` points, of which `P` is one iff `P ∈ O`. -/
lemma erase_card (hO : G.IsMOvoid m O) {l : G.Line} (P : G.Pt) (hl : G.on P l) :
    ((O ∩ G.linePts l).erase P).card = m - (if P ∈ O then 1 else 0) := by
  have hPmem : P ∈ O ∩ G.linePts l ↔ P ∈ O := by simp [linePts, hl]
  have hcard0 : (O ∩ G.linePts l).card = m := hO l
  by_cases hPO : P ∈ O
  · rw [if_pos hPO, Finset.card_erase_of_mem (hPmem.2 hPO), hcard0]
  · rw [if_neg hPO, Finset.erase_eq_of_notMem (by rwa [hPmem]), hcard0]
    simp

/-- Double counting: `Σ_l |O ∩ l| = Σ_{P ∈ O} #{lines through P}`. -/
lemma sum_lines_card_eq (O : Finset G.Pt) :
    (∑ l : G.Line, (O ∩ G.linePts l).card) = ∑ P ∈ O, (G.linesThrough P).card := by
  have h1 : ∀ l : G.Line, (O ∩ G.linePts l).card =
      ∑ P ∈ O, (if G.on P l then (1 : ℕ) else 0) := by
    intro l
    have hfil : (∑ P ∈ O, (if G.on P l then (1 : ℕ) else 0)) =
        (O.filter (fun P => G.on P l)).card := by
      rw [← Finset.sum_filter]; simp
    have hinter : O ∩ G.linePts l = O.filter (fun P => G.on P l) := by
      ext P; simp [linePts]
    rw [hfil, ← hinter]
  rw [Finset.sum_congr rfl (fun l _ => h1 l), Finset.sum_comm]
  refine Finset.sum_congr rfl (fun P _ => ?_)
  have hfil : (∑ l : G.Line, (if G.on P l then (1 : ℕ) else 0)) =
      (G.linesThrough P).card := by
    rw [← Finset.sum_filter]; simp [linesThrough]
  exact hfil

/-- Double counting of the incidences of an m-ovoid with the lines: `|O| = m(q^2+1)`. -/
lemma ovoid_size {m : ℕ} {O : Finset G.Pt} (hO : G.IsMOvoid m O) :
    O.card = m * (q * q + 1) := by
  have h2 := G.sum_lines_card_eq O
  have h3 : (∑ l : G.Line, (O ∩ G.linePts l).card) = (q + 1) * (q * q + 1) * m := by
    rw [Finset.sum_congr rfl (fun l _ => hO l), Finset.sum_const, Finset.card_univ,
      G.card_line, smul_eq_mul]
  have h4 : (∑ P ∈ O, (G.linesThrough P).card) = O.card * (q + 1) := by
    rw [Finset.sum_congr rfl (fun P _ => G.linesThrough_card P), Finset.sum_const, smul_eq_mul,
      mul_comm]
  have hq : 0 < q + 1 := by omega
  have h5 : O.card * (q + 1) = (m * (q * q + 1)) * (q + 1) := by
    rw [← h4, ← h2, h3]; ring
  exact Nat.eq_of_mul_eq_mul_right hq h5

/-- The elementary partition: the `q+1` lines through `P` together with `{P}` cover `P^⊥`. -/
lemma colPts_eq_union (P : G.Pt) :
    G.colPts P = {P} ∪ (G.linesThrough P).biUnion (fun l => (G.linePts l).erase P) := by
  ext Q
  simp only [mem_colPts, Finset.mem_union, Finset.mem_singleton, Finset.mem_biUnion,
    mem_linesThrough, Finset.mem_erase, mem_linePts]
  constructor
  · intro h
    by_cases hQ : Q = P
    · exact Or.inl hQ
    · right
      rw [G.col_iff] at h
      obtain ⟨l, hPl, hQl⟩ := h
      exact ⟨l, hPl, hQ, hQl⟩
  · rintro (rfl | ⟨l, hPl, hQ, hQl⟩)
    · exact G.col_self Q
    · rw [G.col_iff]; exact ⟨l, hPl, hQl⟩

/-- Lemma 2.1(a): `n_P = m(q+1) - q χ(P)` for an m-ovoid `O`, written without subtraction. -/
theorem nP_eq {m : ℕ} {O : Finset G.Pt} (hO : G.IsMOvoid m O) (P : G.Pt) :
    (O ∩ G.colPts P).card + q * (if P ∈ O then 1 else 0) = m * (q + 1) := by
  have hpart : O ∩ G.colPts P = (if P ∈ O then {P} else ∅) ∪
      (G.linesThrough P).biUnion (fun l => (O ∩ G.linePts l).erase P) := by
    rw [colPts_eq_union]
    ext Q
    simp only [Finset.mem_inter, Finset.mem_union, Finset.mem_singleton, Finset.mem_biUnion,
      mem_linesThrough, Finset.mem_erase, mem_linePts]
    constructor
    · rintro ⟨hQO, hQP | ⟨l, hPl, hQP, hQl⟩⟩
      · by_cases hP : P ∈ O
        · left; rw [if_pos hP]; simp [hQP]
        · exact absurd (hQP ▸ hQO) hP
      · exact Or.inr ⟨l, hPl, hQP, hQO, hQl⟩
    · rintro (h | ⟨l, hPl, hQP, hQO, hQl⟩)
      · by_cases hP : P ∈ O
        · rw [if_pos hP] at h
          simp only [Finset.mem_singleton] at h
          subst h
          exact ⟨hP, Or.inl rfl⟩
        · rw [if_neg hP] at h; simp at h
      · exact ⟨hQO, Or.inr ⟨l, hPl, hQP, hQl⟩⟩
  have hdisj : Disjoint (if P ∈ O then {P} else (∅ : Finset G.Pt))
      ((G.linesThrough P).biUnion (fun l => (O ∩ G.linePts l).erase P)) := by
    rw [Finset.disjoint_left]
    intro Q hQ1 hQ2
    simp only [Finset.mem_biUnion, mem_linesThrough, Finset.mem_erase, Finset.mem_inter,
      mem_linePts] at hQ2
    obtain ⟨l, _, hQP, _, _⟩ := hQ2
    split_ifs at hQ1 with hPO
    · simp only [Finset.mem_singleton] at hQ1; exact hQP hQ1
    · simp at hQ1
  have hbiU : ((G.linesThrough P).biUnion (fun l => (O ∩ G.linePts l).erase P)).card =
      (q + 1) * (m - (if P ∈ O then 1 else 0)) := by
    rw [Finset.card_biUnion (fun l1 hl1 l2 hl2 hne => by
      rw [Finset.mem_coe, mem_linesThrough] at hl1 hl2
      show Disjoint ((O ∩ G.linePts l1).erase P) ((O ∩ G.linePts l2).erase P)
      rw [Finset.disjoint_left]
      intro Q hQ1 hQ2
      rw [mem_erase_inter] at hQ1 hQ2
      obtain ⟨h1, _, hQl1⟩ := hQ1
      obtain ⟨_, _, hQl2⟩ := hQ2
      obtain ⟨l', hl', hunt⟩ :=
        G.unique_line P Q (Ne.symm h1) ((G.col_iff P Q).2 ⟨l1, hl1, hQl1⟩)
      have e1 : l1 = l' := hunt l1 ⟨hl1, hQl1⟩
      have e2 : l2 = l' := hunt l2 ⟨hl2, hQl2⟩
      exact hne (by rw [e1, e2]))]
    have hsum : (∑ l ∈ G.linesThrough P, ((O ∩ G.linePts l).erase P).card) =
        ∑ l ∈ G.linesThrough P, (m - (if P ∈ O then 1 else 0)) :=
      Finset.sum_congr rfl (fun l hl => by
        rw [mem_linesThrough] at hl
        exact G.erase_card hO P hl)
    rw [hsum, Finset.sum_const, G.linesThrough_card, smul_eq_mul]
  have hcard : (O ∩ G.colPts P).card =
      (if P ∈ O then 1 else 0) + (q + 1) * (m - (if P ∈ O then 1 else 0)) := by
    rw [hpart, Finset.card_union_of_disjoint hdisj, hbiU]
    congr 1
    split_ifs <;> simp
  rw [hcard]
  by_cases hP1 : P ∈ O
  · have hm1 : 1 ≤ m := by
      have hne : (G.linesThrough P).Nonempty := by
        rw [← Finset.card_pos, G.linesThrough_card]; omega
      obtain ⟨l, hl⟩ := hne
      rw [mem_linesThrough] at hl
      have : 0 < (O ∩ G.linePts l).card :=
        Finset.card_pos.2 ⟨P, by simp [linePts, hl, hP1]⟩
      rw [hO l] at this; exact this
    simp only [if_pos hP1]
    have h1 : (q + 1) * (m - 1) = (q + 1) * m - (q + 1) := by
      rw [Nat.mul_sub_left_distrib, mul_one]
    rw [h1, mul_comm m (q + 1)]
    have h2 : (q + 1) ≤ (q + 1) * m := Nat.le_mul_of_pos_right (q + 1) hm1
    omega
  · simp only [if_neg hP1, Nat.mul_zero, add_zero, Nat.sub_zero]
    rw [mul_comm (q + 1) m]; simp

/-- Lemma 2.1(b): for a hyperbolic line `H`, `|H ∩ O| + |H^⊥ ∩ O| = 2m`. -/
theorem hyp_sum {m : ℕ} {O : Finset G.Pt} (hO : G.IsMOvoid m O) (H : G.Hyp) :
    (O ∩ G.hypPts H).card + (O ∩ G.hypPts (G.polar H)).card = 2 * m := by
  set a := (O ∩ G.hypPts H).card with ha
  set b := (O ∩ G.hypPts (G.polar H)).card with hb
  -- the sum S = Σ_{X ∈ H} |O ∩ X^⊥|, by double counting over Y ∈ O
  have hS : (∑ X ∈ G.hypPts H, (O ∩ G.colPts X).card) = O.card + q * b := by
    have e : ∀ X ∈ G.hypPts H, (O ∩ G.colPts X).card =
        ∑ Y ∈ O, (if G.col X Y then (1 : ℕ) else 0) := by
      intro X _
      have hfil : (∑ Y ∈ O, (if G.col X Y then (1 : ℕ) else 0)) =
          (O.filter (fun Y => G.col X Y)).card := by
        rw [← Finset.sum_filter]; simp
      have hinter : O ∩ G.colPts X = O.filter (fun Y => G.col X Y) := by
        ext Y; simp [colPts]
      rw [hfil, ← hinter]
    rw [Finset.sum_congr rfl e, Finset.sum_comm]
    have hinner : ∀ Y ∈ O, (∑ X ∈ G.hypPts H, (if G.col X Y then (1 : ℕ) else 0)) =
        1 + q * (if Y ∈ G.hypPts (G.polar H) then 1 else 0) := by
      intro Y _
      have hfil : (∑ X ∈ G.hypPts H, (if G.col X Y then (1 : ℕ) else 0)) =
          ((G.hypPts H).filter (fun X => G.col X Y)).card := by
        rw [← Finset.sum_filter]; simp
      rw [hfil]
      by_cases hY : Y ∈ G.hypPts (G.polar H)
      · simp only [if_pos hY]
        have hfil2 : (G.hypPts H).filter (fun X => G.col X Y) = G.hypPts H := by
          ext X
          simp only [Finset.mem_filter]
          constructor
          · exact fun h => h.1
          · intro hX
            exact ⟨hX, (G.polar_mem H Y).1 hY X hX⟩
        rw [hfil2, G.hyp_card H]; ring
      · simp only [if_neg hY, mul_zero, add_zero]
        rcases G.hyp_dichotomy H Y with h | ⟨X0, hX0, huniq⟩
        · exact absurd h hY
        · have hfil2 : (G.hypPts H).filter (fun X => G.col X Y) = {X0} := by
            ext X
            simp only [Finset.mem_filter, Finset.mem_singleton]
            constructor
            · intro h; exact huniq X h
            · rintro rfl; exact hX0
          rw [hfil2]; simp
    rw [Finset.sum_congr rfl hinner, Finset.sum_add_distrib]
    have hb1 : (∑ Y ∈ O, (if Y ∈ G.hypPts (G.polar H) then (1 : ℕ) else 0)) = b := by
      have hfil : (∑ Y ∈ O, (if Y ∈ G.hypPts (G.polar H) then (1 : ℕ) else 0)) =
          (O.filter (fun Y => Y ∈ G.hypPts (G.polar H))).card := by
        rw [← Finset.sum_filter]; simp
      rw [hfil]
      exact hb.symm
    have hq1 : (∑ x ∈ O, q * (if x ∈ G.hypPts (G.polar H) then (1 : ℕ) else 0)) = q * b := by
      rw [← Finset.mul_sum, hb1]
    rw [hq1]
    have h1 : (∑ x ∈ O, (1 : ℕ)) = O.card := by simp
    rw [h1]
  -- the same sum S from Lemma 2.1(a)
  have hqa : (∑ X ∈ G.hypPts H, q * (if X ∈ O then 1 else 0)) = q * a := by
    rw [← Finset.mul_sum]
    congr 1
    have hfe : (G.hypPts H).filter (fun X => X ∈ O) = O ∩ G.hypPts H := by
      ext X; simp only [Finset.mem_filter, Finset.mem_inter]; tauto
    have hfil : (∑ X ∈ G.hypPts H, (if X ∈ O then (1 : ℕ) else 0)) = (O ∩ G.hypPts H).card := by
      rw [← Finset.sum_filter, hfe]; simp
    rw [hfil, ha]
  have hS2 : (∑ X ∈ G.hypPts H, (O ∩ G.colPts X).card) + q * a =
      m * (q + 1) * (q + 1) := by
    have hterm : ∀ X ∈ G.hypPts H,
        (O ∩ G.colPts X).card = m * (q + 1) - q * (if X ∈ O then 1 else 0) := by
      intro X _
      have := G.nP_eq hO X
      omega
    have hle : ∀ X ∈ G.hypPts H, q * (if X ∈ O then 1 else 0) ≤ m * (q + 1) := by
      intro X _
      have := G.nP_eq hO X
      omega
    have hle2 : q * a ≤ (q + 1) * (m * (q + 1)) := by
      have hsum := Finset.sum_le_sum hle
      rw [Finset.sum_const, G.hyp_card H, smul_eq_mul, hqa] at hsum
      exact hsum
    rw [Finset.sum_congr rfl hterm, Finset.sum_tsub_distrib (G.hypPts H) hle]
    rw [Finset.sum_const, G.hyp_card H, smul_eq_mul, hqa, Nat.sub_add_cancel hle2]
    ring
  -- combine
  rw [hS, G.ovoid_size hO] at hS2
  have hq2 : q * (a + b) = 2 * q * m := by
    have hexp : m * (q * q + 1) + 2 * q * m = m * (q + 1) * (q + 1) := by ring
    nlinarith [hS2, hexp]
  have hqpos : 0 < q := by have := G.hq; omega
  rw [ha, hb]
  exact Nat.eq_of_mul_eq_mul_left hqpos (by rw [hq2]; ring)

end Frame

end MOvoidB
