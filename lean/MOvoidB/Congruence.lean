import MOvoidB.Frame
import MOvoidB.Orbit

/-!
# `MOvoidB.Congruence`: Lemma 3.1 and the arithmetic content of Theorems 4.2, 5.1, 5.3, 6.2

* `fixed_line_ti`, `fixed_line_hyp`, `fixed_pair_congr`: Lemma 3.1 in the frame (the
  hyperbolic pair congruence is formula (1) of the paper);
* `inv_caseF_even` (Theorem 4.2(a));
* `inv_I1_arith` (Theorem 4.2(b), the arithmetic conclusion);
* `inv_I2_arith` (Theorem 4.2(c), the arithmetic conclusion);
* `root_identity_zero`, `root_identity_one`, `root_group_conclusion` (Theorem 5.1);
* `type4_congr`, `type4_nontrivial`, `type22_minus` (Theorem 5.3, types (4), (2,2)+, (2,2)-);
* `ss_S1_congr`, `ss_S3_congr`, `ss_C1_congr`, `ss_C2_dvd`, `ss_C3_dvd` (Theorem 6.2).
-/

open Finset
open scoped BigOperators

namespace MOvoidB

namespace Frame

variable {q : ℕ} (G : Frame q)

/-! ### Lemma 3.1 in the frame -/

/-- Lemma 3.1, totally isotropic line: a permutation `σ` of prime order `p` that stabilises
the ovoid `O` and the t.i. line `l` satisfies `m ≡ |O ∩ Fix(σ)| (mod p)` on `l`. -/
theorem fixed_line_ti {m p : ℕ} [Fact p.Prime] {l : G.Line} (σ : Equiv.Perm G.Pt)
    (hσ : σ ^ p = 1) (hl : ∀ x, x ∈ G.linePts l → σ x ∈ G.linePts l)
    {O : Finset G.Pt} (hO : G.IsMOvoid m O) (hσO : ∀ x ∈ O, σ x ∈ O) :
    ((O ∩ G.linePts l).filter (fun x => σ x = x)).card ≡ m [MOD p] := by
  have hA : ∀ x ∈ O ∩ G.linePts l, σ x ∈ O ∩ G.linePts l := by
    intro x hx
    rw [Finset.mem_inter] at hx ⊢
    exact ⟨hσO x hx.1, hl x hx.2⟩
  have h := card_modEq_fixed p σ hσ (O ∩ G.linePts l) hA
  rwa [hO l] at h

/-- Lemma 3.1, hyperbolic line: `|O ∩ H| ≡ |O ∩ Fix(σ)| (mod p)` on the hyperbolic line `H`. -/
theorem fixed_line_hyp {m p : ℕ} [Fact p.Prime] (H : G.Hyp) (σ : Equiv.Perm G.Pt)
    (hσ : σ ^ p = 1) (hH : ∀ x, x ∈ G.hypPts H → σ x ∈ G.hypPts H)
    {O : Finset G.Pt} (_hO : G.IsMOvoid m O) (hσO : ∀ x ∈ O, σ x ∈ O) :
    ((O ∩ G.hypPts H).filter (fun x => σ x = x)).card ≡ (O ∩ G.hypPts H).card [MOD p] := by
  have hA : ∀ x ∈ O ∩ G.hypPts H, σ x ∈ O ∩ G.hypPts H := by
    intro x hx
    rw [Finset.mem_inter] at hx ⊢
    exact ⟨hσO x hx.1, hH x hx.2⟩
  exact card_modEq_fixed p σ hσ (O ∩ G.hypPts H) hA

/-- Formula (1) of the paper: if `σ` of prime order `p` stabilises `H` and `H^⊥` and the
ovoid, then `2m ≡ |O ∩ F| + |O ∩ F'| (mod p)` for the fixed points on the two lines. -/
theorem fixed_pair_congr {m p : ℕ} [Fact p.Prime] (H : G.Hyp) (σ : Equiv.Perm G.Pt)
    (hσ : σ ^ p = 1) (hH : ∀ x, x ∈ G.hypPts H → σ x ∈ G.hypPts H)
    (hH' : ∀ x, x ∈ G.hypPts (G.polar H) → σ x ∈ G.hypPts (G.polar H))
    {O : Finset G.Pt} (hO : G.IsMOvoid m O) (hσO : ∀ x ∈ O, σ x ∈ O) :
    ((O ∩ G.hypPts H).filter (fun x => σ x = x)).card +
        ((O ∩ G.hypPts (G.polar H)).filter (fun x => σ x = x)).card ≡ 2 * m [MOD p] := by
  have h1 := G.fixed_line_hyp H σ hσ hH hO hσO
  have h2 := G.fixed_line_hyp (G.polar H) σ hσ hH' hO hσO
  have hsum := G.hyp_sum hO H
  exact (h1.add h2).trans (by rw [hsum])

/-! ### Theorem 4.2: involutions -/

/-- Theorem 4.2(a) (case (F)): an involution without fixed points that stabilises `O` and a
t.i. line forces `m` even. -/
theorem inv_caseF_even {m : ℕ} (σ : Equiv.Perm G.Pt) (hσ : σ ^ 2 = 1)
    (hnofix : ∀ x, σ x ≠ x) {O : Finset G.Pt} (hO : G.IsMOvoid m O)
    (hσO : ∀ x ∈ O, σ x ∈ O) (l : G.Line) (hl : ∀ x, x ∈ G.linePts l → σ x ∈ G.linePts l) :
    Even m := by
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have h := G.fixed_line_ti (l := l) σ hσ hl hO hσO
  have hzero : ((O ∩ G.linePts l).filter (fun x => σ x = x)) = ∅ := by
    rw [Finset.filter_eq_empty_iff]
    intro x _ hx
    exact hnofix x hx
  rw [hzero, Finset.card_empty] at h
  have h' : (0 : ℕ) % 2 = m % 2 := h
  have hm : m % 2 = 0 := by omega
  exact Nat.even_iff.mpr hm

/-- Theorem 4.2(b), arithmetic: `χ(X) + χ(Y) ≡ m (mod 2)` for all `X ∈ ℓ, Y ∈ ℓ^⊥`, with
`|ℓ| = |ℓ^⊥| = q+1`, `q` odd, gives in case `m` even only `{0, q+1}` and in case `m` odd
`2m = q+1`. -/
theorem inv_I1_arith {m : ℕ} (_hq : Odd q) {X Y : Type} [Fintype X] [Fintype Y]
    (hx : Fintype.card X = q + 1) (hy : Fintype.card Y = q + 1)
    (χX : X → ℕ) (χY : Y → ℕ) (hχX : ∀ x, χX x ≤ 1) (hχY : ∀ y, χY y ≤ 1)
    (hcong : ∀ x y, (χX x + χY y) ≡ m [MOD 2])
    (hsum : (∑ x, χX x) + (∑ y, χY y) = 2 * m) :
    ((m % 2 = 0) ∧ (((∑ x, χX x) = 0 ∧ (∑ y, χY y) = 0) ∨
                   ((∑ x, χX x) = q + 1 ∧ (∑ y, χY y) = q + 1))) ∨
    ((m % 2 = 1) ∧ 2 * m = q + 1) := by
  classical
  have hX : Nonempty X := by
    rw [← Fintype.card_pos_iff]; omega
  have hY : Nonempty Y := by
    rw [← Fintype.card_pos_iff]; omega
  obtain ⟨x0⟩ := hX
  obtain ⟨y0⟩ := hY
  -- χX is constant, χY is constant
  have hconstX : ∀ x, χX x = χX x0 := by
    intro x
    have a := hcong x y0
    have b := hcong x0 y0
    have hab : (χX x + χY y0) % 2 = (χX x0 + χY y0) % 2 := a.trans b.symm
    have := hχX x; have := hχX x0; have := hχY y0
    omega
  have hconstY : ∀ y, χY y = χY y0 := by
    intro y
    have a := hcong x0 y
    have b := hcong x0 y0
    have hab : (χX x0 + χY y) % 2 = (χX x0 + χY y0) % 2 := a.trans b.symm
    have := hχX x0; have := hχY y; have := hχY y0
    omega
  have hsX : (∑ x, χX x) = χX x0 * (q + 1) := by
    rw [Finset.sum_congr rfl (fun x _ => hconstX x), Finset.sum_const, Finset.card_univ, hx,
      smul_eq_mul]; ring
  have hsY : (∑ y, χY y) = χY y0 * (q + 1) := by
    rw [Finset.sum_congr rfl (fun y _ => hconstY y), Finset.sum_const, Finset.card_univ, hy,
      smul_eq_mul]; ring
  have hpar : (χX x0 + χY y0) % 2 = m % 2 := hcong x0 y0
  have hc0 : χX x0 = 0 ∨ χX x0 = 1 := by have := hχX x0; omega
  have hd0 : χY y0 = 0 ∨ χY y0 = 1 := by have := hχY y0; omega
  rw [hsX, hsY] at hsum ⊢
  rcases hc0 with hc | hc <;> rcases hd0 with hd | hd <;>
    rw [hc, hd] at hpar hsum ⊢ <;>
    simp only [zero_mul, one_mul, add_zero, zero_add] at hpar hsum ⊢
  · left; exact ⟨by omega, Or.inl ⟨trivial, trivial⟩⟩
  · right; exact ⟨by omega, by omega⟩
  · right; exact ⟨by omega, by omega⟩
  · left; exact ⟨by omega, Or.inr ⟨trivial, trivial⟩⟩

/-- Theorem 4.2(c), arithmetic: if `χ(X) + χ(X') ≡ m (mod 2)` along a bijection `b : M1 → M2`
of two `(q+1)`-sets and `|O ∩ M1| + |O ∩ M2| = 2m`, then for `m` odd `2m = q+1`. -/
theorem inv_I2_arith {m : ℕ} {X Y : Type} [Fintype X] [Fintype Y] (b : X ≃ Y)
    (hx : Fintype.card X = q + 1)
    (χX : X → ℕ) (χY : Y → ℕ) (hχX : ∀ x, χX x ≤ 1) (hχY : ∀ y, χY y ≤ 1)
    (hm : Odd m) (hcong : ∀ x, (χX x + χY (b x)) ≡ m [MOD 2])
    (hsum : (∑ x, χX x) + (∑ y, χY y) = 2 * m) :
    2 * m = q + 1 := by
  classical
  have hm1 : m % 2 = 1 := by
    rw [Nat.odd_iff] at hm; exact hm
  have hodd : ∀ x, χX x + χY (b x) = 1 := by
    intro x
    have h := hcong x
    change (χX x + χY (b x)) % 2 = m % 2 at h
    have hlt : χX x + χY (b x) ≤ 2 := by have := hχX x; have := hχY (b x); omega
    omega
  have hcard : (∑ x, (χX x + χY (b x))) = Fintype.card X := by
    rw [Finset.sum_congr rfl (fun x _ => hodd x)]
    simp
  have hsumY : (∑ x, χY (b x)) = ∑ y, χY y := Equiv.sum_comp b χY
  rw [Finset.sum_add_distrib, hsumY] at hcard
  rw [hx] at hcard
  omega

/-- Theorem 5.1, the algebraic identity for `ε = 0`. -/
theorem root_identity_zero (q m : ℤ) :
    (q ^ 2 - m * (q - 1)) * (2 * m) * (2 * m - 1) +
        m * (q - 1) * (2 * m - q) * (2 * m - q - 1) -
        (m * (q + 1) * (m * (q + 1) - 1) - (q + 1) * m * (m - 1))
      = m * q * (q ^ 2 - 2 * q - 1 - m * (q - 3)) := by ring

/-- Theorem 5.1, the algebraic identity for `ε = 1`. -/
theorem root_identity_one (q m : ℤ) :
    (q ^ 2 - (m * (q - 1) + 1)) * (2 * m - 1) * (2 * m - 1 - 1) +
        (m * (q - 1) + 1) * (2 * m - 1 - q) * (2 * m - 1 - q - 1) -
        ((m * (q + 1) - q) * (m * (q + 1) - q - 1) - (q + 1) * m * (m - 1))
      = q * (q + 1 - m) * ((q - 3) * m + 2) := by ring

/-- Theorem 5.1, the arithmetic conclusion: for `3 ≤ q`, `0 ≤ m ≤ q+1` the second-moment
identity (with `N1 = m(q−1)+ε`, `b = 2m−ε`, `n = m(q+1)−qε`, `ε ∈ {0,1}`) has only the
trivial solutions `m = 0` and `m = q+1`. -/
theorem root_group_conclusion {q m ε N1 b n : ℤ} (hq : 3 ≤ q) (hm0 : 0 ≤ m) (hm : m ≤ q + 1)
    (hε : ε = 0 ∨ ε = 1) (hN1 : N1 = m * (q - 1) + ε) (hb : b = 2 * m - ε)
    (hn : n = m * (q + 1) - q * ε)
    (hid : (q ^ 2 - N1) * b * (b - 1) + N1 * (b - q) * (b - q - 1)
      = n * (n - 1) - (q + 1) * m * (m - 1)) :
    m = 0 ∨ m = q + 1 := by
  rcases hε with rfl | rfl
  · rw [hN1, hb, hn] at hid
    have h0 := root_identity_zero q m
    have h : m * q * (q ^ 2 - 2 * q - 1 - m * (q - 3)) = 0 := by nlinarith [hid, h0]
    rcases mul_eq_zero.mp h with h1 | h1
    · rcases mul_eq_zero.mp h1 with h2 | h2
      · left; exact h2
      · exfalso; omega
    · right
      have hfact : (q - 3) * (q + 1 - m) + 2 = q ^ 2 - 2 * q - 1 - m * (q - 3) := by ring
      nlinarith [h1, hfact, hq, hm]
  · rw [hN1, hb, hn] at hid
    have h0 := root_identity_one q m
    have h : q * (q + 1 - m) * ((q - 3) * m + 2) = 0 := by nlinarith [hid, h0]
    have hq0 : q ≠ 0 := by omega
    have hpos : (q - 3) * m + 2 ≠ 0 := by nlinarith
    rcases mul_eq_zero.mp h with h1 | h1
    · rcases mul_eq_zero.mp h1 with h2 | h2
      · exfalso; exact hq0 h2
      · right; omega
    · exfalso; exact hpos h1

/-! ### Theorem 5.3: elements of order `p` -/

/-- Arithmetic core of Theorem 5.3 (types (4) and (2,2)+): `m ≡ e (mod p)` with `e ∈ {0,1}`
and `m ≤ p+1` forces `m ∈ {0, 1, p, p+1}`. -/
theorem type4_congr {p m e : ℕ} (hp : 3 ≤ p) (he : e = 0 ∨ e = 1) (hm : m ≤ p + 1)
    (h : m ≡ e [MOD p]) : m = 0 ∨ m = 1 ∨ m = p ∨ m = p + 1 := by
  have hep : e % p = e := Nat.mod_eq_of_lt (by omega)
  by_cases hlt : m < p
  · have hmp : m % p = m := Nat.mod_eq_of_lt hlt
    have hme : m = e := by
      have h' : m % p = e % p := h
      rw [hmp, hep] at h'
      exact h'
    rcases he with rfl | rfl
    · left; exact hme
    · right; left; exact hme
  · have hcases : m = p ∨ m = p + 1 := by omega
    rcases hcases with rfl | rfl
    · right; right; left; rfl
    · have h1 : (p + 1) % p = 1 := by
        have hlt : (1 : ℕ) < p := by omega
        rw [Nat.add_mod, Nat.mod_self, zero_add, Nat.mod_eq_of_lt hlt, Nat.mod_eq_of_lt hlt]
      have h' : (p + 1) % p = e % p := h
      rw [h1, hep] at h'
      rcases he with rfl | rfl
      · exfalso; omega
      · right; right; right; rfl

/-- Arithmetic core of Theorem 5.3: a non-trivial value `2 ≤ m ≤ p−1` is impossible when
`m ≡ e (mod p)`, `e ∈ {0,1}`, `p ≥ 3`. -/
theorem type4_nontrivial {p m e : ℕ} (hp : 3 ≤ p) (he : e = 0 ∨ e = 1) (hm2 : 2 ≤ m)
    (hm1 : m ≤ p - 1) (h : m ≡ e [MOD p]) : False := by
  have := type4_congr hp he (by omega) h
  omega

/-- Arithmetic core of Theorem 5.3, type (2,2)⁻: `c(u) = χ(u) + χ(τu) ∈ {0,1,2}` is
constant with `2m ≡ c (mod p)` and `2m = (p+1)c`; for `2 ≤ m ≤ p−1` this gives `c = 1` and
`2m = p+1`. -/
theorem type22_minus {p m : ℕ} (hp : 3 ≤ p) {ι : Type} [Fintype ι]
    (hι : Fintype.card ι = p + 1) (c : ι → ℕ) (hc : ∀ i, c i ≤ 2)
    (hcong : ∀ i, (2 * m) ≡ c i [MOD p]) (hsum : ∑ i, c i = 2 * m)
    (hm2 : 2 ≤ m) (hm1 : m ≤ p - 1) :
    2 * m = p + 1 := by
  classical
  have hne : Nonempty ι := by
    rw [← Fintype.card_pos_iff]; omega
  obtain ⟨i0⟩ := hne
  have hconst : ∀ i, c i = c i0 := by
    intro i
    have h1 : c i ≡ c i0 [MOD p] := (hcong i).symm.trans (hcong i0)
    exact Nat.ModEq.eq_of_lt_of_lt h1 (by have := hc i; omega) (by have := hc i0; omega)
  have hsum2 : (∑ i, c i) = Fintype.card ι * c i0 := by
    rw [Finset.sum_congr rfl (fun i _ => hconst i), Finset.sum_const, Finset.card_univ,
      smul_eq_mul]
  rw [hsum2, hι] at hsum
  have hc0 := hc i0
  have hcases : c i0 = 0 ∨ c i0 = 1 ∨ c i0 = 2 := by omega
  rcases hcases with h | h | h
  · rw [h] at hsum; simp at hsum; omega
  · rw [h] at hsum; simpa using hsum.symm
  · rw [h] at hsum; omega

/-! ### Theorem 6.2: semisimple elements of odd prime order -/

/-- Theorem 6.2 (S1): `χ = f` on the fixed line, `e = χ(E1) = χ(E2)`, and `m ≡ e + f`. -/
theorem ss_S1_congr {r m : ℕ} [Fact r.Prime] (hr : 3 ≤ r) {ι : Type} (x0 : ι)
    (χ : ι → ℕ) (hχ : ∀ x, χ x ≤ 1) (e1 e2 : ℕ) (he1 : e1 ≤ 1) (he2 : e2 ≤ 1)
    (h1 : ∀ x, (χ x + e1) ≡ m [MOD r]) (h2 : ∀ x, (χ x + e2) ≡ m [MOD r]) :
    e1 = e2 ∧ (∀ x, χ x = χ x0) ∧ m ≡ e1 + χ x0 [MOD r] := by
  have heq : e1 = e2 := by
    have := (h1 x0).trans (h2 x0).symm
    have ha : χ x0 + e1 < r := by have := hχ x0; omega
    have hb : χ x0 + e2 < r := by have := hχ x0; omega
    have := Nat.ModEq.eq_of_lt_of_lt this ha hb
    omega
  have hconst : ∀ x, χ x = χ x0 := by
    intro x
    have := (h1 x).trans (h1 x0).symm
    have ha : χ x + e1 < r := by have := hχ x; omega
    have hb : χ x0 + e1 < r := by have := hχ x0; omega
    have := Nat.ModEq.eq_of_lt_of_lt this ha hb
    omega
  refine ⟨heq, hconst, ?_⟩
  rw [add_comm e1 (χ x0)]
  exact (h1 x0).symm

/-- Theorem 6.2 (S3): the four fixed points `E1, E2` on `ℓ` and `E3, E4` on `ℓ^⊥` give
`χ(E1) = χ(E2) = e`, `χ(E3) = χ(E4) = f` and `m ≡ e + f (mod r)`. -/
theorem ss_S3_congr {r m : ℕ} [Fact r.Prime] (hr : 3 ≤ r) (a1 a2 b1 b2 : ℕ)
    (ha1 : a1 ≤ 1) (ha2 : a2 ≤ 1) (hb1 : b1 ≤ 1) (hb2 : b2 ≤ 1)
    (h11 : (a1 + b1) ≡ m [MOD r]) (h12 : (a1 + b2) ≡ m [MOD r])
    (h21 : (a2 + b1) ≡ m [MOD r]) (_h22 : (a2 + b2) ≡ m [MOD r]) :
    a1 = a2 ∧ b1 = b2 ∧ m ≡ a1 + b1 [MOD r] := by
  have e1 : a1 = a2 := by
    have := h11.trans h21.symm
    have := Nat.ModEq.eq_of_lt_of_lt this (by omega) (by omega)
    omega
  have e2 : b1 = b2 := by
    have := h11.trans h12.symm
    have := Nat.ModEq.eq_of_lt_of_lt this (by omega) (by omega)
    omega
  exact ⟨e1, e2, h11.symm⟩

/-- Theorem 6.2 (C1): `σ` of prime order `r` stabilises the polar line `H^⊥` of `H` and has
no fixed point there; then `|O ∩ H^⊥| ≡ 0` and `|O ∩ H| ≡ 2m (mod r)`. -/
theorem ss_C1_congr {m r : ℕ} [Fact r.Prime] {H : G.Hyp} (σ : Equiv.Perm G.Pt)
    (hσ : σ ^ r = 1) (hH2 : ∀ x, x ∈ G.hypPts (G.polar H) → σ x ∈ G.hypPts (G.polar H))
    (hfix2 : ∀ x, x ∈ G.hypPts (G.polar H) → σ x ≠ x)
    {O : Finset G.Pt} (hO : G.IsMOvoid m O) (hσO : ∀ x ∈ O, σ x ∈ O) :
    r ∣ (O ∩ G.hypPts (G.polar H)).card ∧
        ((O ∩ G.hypPts H).card ≡ 2 * m [MOD r]) := by
  have hh := G.fixed_line_hyp (G.polar H) σ hσ hH2 hO hσO
  have hzero : ((O ∩ G.hypPts (G.polar H)).filter (fun x => σ x = x)) = ∅ := by
    rw [Finset.filter_eq_empty_iff]
    intro x hx hfix
    rw [Finset.mem_inter] at hx
    exact hfix2 x hx.2 hfix
  rw [hzero, Finset.card_empty] at hh
  have hdvd : r ∣ (O ∩ G.hypPts (G.polar H)).card := by
    have := hh.symm
    exact Nat.modEq_zero_iff_dvd.mp this
  refine ⟨hdvd, ?_⟩
  have hsum := G.hyp_sum hO H
  have hb0 : (O ∩ G.hypPts (G.polar H)).card ≡ 0 [MOD r] := by
    have := hh.symm
    exact this
  have : (O ∩ G.hypPts H).card ≡ (O ∩ G.hypPts H).card + (O ∩ G.hypPts (G.polar H)).card [MOD r] := by
    have := (Nat.ModEq.refl (O ∩ G.hypPts H).card).add hb0
    simpa using this.symm
  rwa [hsum] at this

/-- Theorem 6.2 (C2): `r | 2m` and `r ≠ 2` force `r | m`. -/
theorem ss_C2_dvd {r m : ℕ} [Fact r.Prime] (hr : r ≠ 2) (h : r ∣ 2 * m) : r ∣ m := by
  rcases (Fact.out : r.Prime).dvd_mul.mp h with h2 | hm
  · exfalso
    have hle : r ≤ 2 := Nat.le_of_dvd (by norm_num) h2
    have h2le : 2 ≤ r := (Fact.out : r.Prime).two_le
    exact hr (by omega)
  · exact hm

/-- Theorem 6.2 (C3): `σ` of prime order `r` fixes a t.i. line `l` and has no fixed point
on it; then `r | m`. -/
theorem ss_C3_dvd {m r : ℕ} [Fact r.Prime] {l : G.Line} (σ : Equiv.Perm G.Pt)
    (hσ : σ ^ r = 1) (hl : ∀ x, x ∈ G.linePts l → σ x ∈ G.linePts l)
    (hnofix : ∀ x, x ∈ G.linePts l → σ x ≠ x)
    {O : Finset G.Pt} (hO : G.IsMOvoid m O) (hσO : ∀ x ∈ O, σ x ∈ O) :
    r ∣ m := by
  have h := G.fixed_line_ti (l := l) σ hσ hl hO hσO
  have hzero : ((O ∩ G.linePts l).filter (fun x => σ x = x)) = ∅ := by
    rw [Finset.filter_eq_empty_iff]
    intro x hx hfix
    rw [Finset.mem_inter] at hx
    exact hnofix x hx.2 hfix
  rw [hzero, Finset.card_empty] at h
  exact Nat.modEq_zero_iff_dvd.mp h.symm

end Frame

end MOvoidB
