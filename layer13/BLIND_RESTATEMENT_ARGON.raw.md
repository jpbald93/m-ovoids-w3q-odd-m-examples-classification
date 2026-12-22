```lean
import Mathlib

open scoped BigOperators

structure GQFrame where
  q : ℕ
  hq : 2 ≤ q
  Pt : Type
  Line : Type
  Hyp : Type
  fintypePt : Fintype Pt
  decEqPt : DecidableEq Pt
  fintypeLine : Fintype Line
  decEqLine : DecidableEq Line
  fintypeHyp : Fintype Hyp
  decEqHyp : DecidableEq Hyp
  onRel : Pt → Line → Prop
  decOn : DecidableRel onRel
  col : Pt → Pt → Prop
  decCol : DecidableRel col
  line_card : ∀ l : Line, (Finset.univ.filter (fun P => onRel P l)).card = q + 1
  pt_lines_card : ∀ P : Pt, (Finset.univ.filter (fun l => onRel P l)).card = q + 1
  col_symm : Symmetric col
  col_refl : Reflexive col
  col_iff : ∀ P Q : Pt, col P Q ↔ ∃ l : Line, onRel P l ∧ onRel Q l
  unique_line : ∀ P Q : Pt, P ≠ Q → col P Q → ∃! l : Line, onRel P l ∧ onRel Q l
  gq_axiom : ∀ (P : Pt) (l : Line), ¬ onRel P l →
    ∃! Q : Pt, onRel Q l ∧ col P Q
  card_pts : Fintype.card Pt = (q + 1) * (q ^ 2 + 1)
  card_lines : Fintype.card Line = (q + 1) * (q ^ 2 + 1)
  hypPts : Hyp → Finset Pt
  hypPts_card : ∀ H : Hyp, (hypPts H).card = q + 1
  hypPts_noncol : ∀ (H : Hyp) (P Q : Pt), P ∈ hypPts H → Q ∈ hypPts H → P ≠ Q → ¬ col P Q
  polar : Hyp → Hyp
  polar_invol : ∀ H : Hyp, polar (polar H) = H
  hypPts_disj : ∀ H : Hyp, Disjoint (hypPts H) (hypPts (polar H))
  polar_char : ∀ (H : Hyp) (Y : Pt), Y ∈ hypPts (polar H) ↔ ∀ X ∈ hypPts H, col Y X
  hyp_dichotomy : ∀ (H : Hyp) (Y : Pt),
    Y ∈ hypPts (polar H) ∨ ∃! X : Pt, X ∈ hypPts H ∧ col X Y

attribute [instance] GQFrame.fintypePt GQFrame.decEqPt
  GQFrame.fintypeLine GQFrame.decEqLine
  GQFrame.fintypeHyp GQFrame.decEqHyp
  GQFrame.decOn GQFrame.decCol

def GQFrame.linePts (F : GQFrame) (l : F.Line) : Finset F.Pt :=
  Finset.univ.filter (fun P => F.onRel P l)

def GQFrame.IsMOvoid (F : GQFrame) (m : ℕ) (O : Finset F.Pt) : Prop :=
  ∀ l : F.Line, (O.filter (fun P => F.onRel P l)).card = m

def GQFrame.chi (F : GQFrame) (O : Finset F.Pt) (P : F.Pt) : ℕ :=
  if P ∈ O then 1 else 0

-- blind_1 size of an m-ovoid
theorem blind_1 (F : GQFrame) (m : ℕ) (O : Finset F.Pt)
    (hO : F.IsMOvoid m O) :
    O.card = m * (F.q ^ 2 + 1) := by sorry

-- blind_2 Lemma 2.1(a)
theorem blind_2 (F : GQFrame) (m : ℕ) (O : Finset F.Pt)
    (hO : F.IsMOvoid m O) (P : F.Pt) :
    (O.filter (fun Q => F.col P Q)).card + F.q * F.chi O P = m * (F.q + 1) := by sorry

-- blind_3 Lemma 2.1(b)
theorem blind_3 (F : GQFrame) (m : ℕ) (O : Finset F.Pt)
    (hO : F.IsMOvoid m O) (H : F.Hyp) :
    (O ∩ F.hypPts H).card + (O ∩ F.hypPts (F.polar H)).card = 2 * m := by sorry

-- blind_4 orbit congruence
theorem blind_4 {X : Type*} [Fintype X] [DecidableEq X]
    (p : ℕ) (hp : Nat.Prime p) (sigma : Equiv.Perm X)
    (hord : sigma ^ p = 1) (A : Finset X)
    (hA : A.map sigma.toEmbedding ⊆ A) :
    (A.filter (fun x => sigma x = x)).card ≡ A.card [MOD p] := by sorry

-- blind_5 fixed line congruence
theorem blind_5 (F : GQFrame) (m p : ℕ) (hp : Nat.Prime p)
    (O : Finset F.Pt) (hO : F.IsMOvoid m O)
    (sigma : Equiv.Perm F.Pt) (hord : sigma ^ p = 1)
    (hO_stab : O.map sigma.toEmbedding = O) :
    (∀ l : F.Line, (F.linePts l).map sigma.toEmbedding = F.linePts l →
      ((O.filter (fun P => F.onRel P l)).filter (fun P => sigma P = P)).card ≡ m [MOD p]) ∧
    (∀ H : F.Hyp,
      (F.hypPts H).map sigma.toEmbedding = F.hypPts H →
      (F.hypPts (F.polar H)).map sigma.toEmbedding = F.hypPts (F.polar H) →
      ((O ∩ F.hypPts H).filter (fun P => sigma P = P)).card +
      ((O ∩ F.hypPts (F.polar H)).filter (fun P => sigma P = P)).card ≡ 2 * m [MOD p]) := by sorry

-- blind_6 involution with no fixed point gives m even
theorem blind_6 (F : GQFrame) (m : ℕ) (O : Finset F.Pt) (hO : F.IsMOvoid m O)
    (sigma : Equiv.Perm F.Pt) (hinv : sigma ^ 2 = 1)
    (hnofix : ∀ P : F.Pt, sigma P ≠ P)
    (hO_stab : O.map sigma.toEmbedding = O)
    (l : F.Line) (hl_stab : (F.linePts l).map sigma.toEmbedding = F.linePts l) :
    Even m := by sorry

-- blind_7 the arithmetic statement (b) for involutions of type (I1)
theorem blind_7 {X Y : Type*} [Fintype X] [Fintype Y]
    (q m : ℕ) (hX : Fintype.card X = q + 1) (hY : Fintype.card Y = q + 1)
    (chiX : X → ℕ) (chiY : Y → ℕ)
    (hchiX : ∀ x, chiX x ≤ 1) (hchiY : ∀ y, chiY y ≤ 1)
    (hcong : ∀ x y, chiX x + chiY y ≡ m [MOD 2])
    (hsum : (∑ x, chiX x) + (∑ y, chiY y) = 2 * m)
    (hq : Odd q) :
    (Even m ∧ (((∑ x, chiX x) = 0 ∧ (∑ y, chiY y) = 0) ∨
               ((∑ x, chiX x) = q + 1 ∧ (∑ y, chiY y) = q + 1))) ∨
    (Odd m ∧ 2 * m = q + 1) := by sorry

-- blind_8 the arithmetic statement (c) for involutions of type (I2)
theorem blind_8 {X Y : Type*} [Fintype X] [Fintype Y]
    (q m : ℕ) (b : X ≃ Y) (hX : Fintype.card X = q + 1)
    (chiX : X → ℕ) (chiY : Y → ℕ)
    (hchiX : ∀ x, chiX x ≤ 1) (hchiY : ∀ y, chiY y ≤ 1)
    (hm : Odd m)
    (hcong : ∀ x, chiX x + chiY (b x) ≡ m [MOD 2])
    (hsum : (∑ x, chiX x) + (∑ y, chiY y) = 2 * m) :
    2 * m = q + 1 := by sorry

-- blind_9 the order-p identities and arithmetic conclusion
theorem blind_9 (q m eps : ℤ) :
    let N1 := m * (q - 1) + eps
    let b := 2 * m - eps
    let n := m * (q + 1) - q * eps
    ((eps = 0 →
      (q ^ 2 - N1) * b * (b - 1) + N1 * (b - q) * (b - q - 1) -
        (n * (n - 1) - (q + 1) * m * (m - 1)) =
        m * q * (q ^ 2 - 2 * q - 1 - m * (q - 3))) ∧
     (eps = 1 →
      (q ^ 2 - N1) * b * (b - 1) + N1 * (b - q) * (b - q - 1) -
        (n * (n - 1) - (q + 1) * m * (m - 1)) =
        q * (q + 1 - m) * ((q - 3) * m + 2)) ∧
     (3 ≤ q → 0 ≤ m → m ≤ q + 1 → (eps = 0 ∨ eps = 1) →
      (q ^ 2 - N1) * b * (b - 1) + N1 * (b - q) * (b - q - 1) =
        n * (n - 1) - (q + 1) * m * (m - 1) →
      m = 0 ∨ m = q + 1)) := by sorry

-- blind_10 the type-(4)/(2,2)+ arithmetic statement
theorem blind_10 (p m e : ℕ) (hp : 3 ≤ p) (he : e = 0 ∨ e = 1)
    (hm : m ≤ p + 1) :
    (m ≡ e [MOD p] → m = 0 ∨ m = 1 ∨ m = p ∨ m = p + 1) ∧
    (2 ≤ m → m ≤ p - 1 → ¬ (m ≡ e [MOD p])) := by sorry

-- blind_11 the type-(2,2)- arithmetic statement
theorem blind_11 {iota : Type*} [Fintype iota]
    (p m : ℕ) (hp : 3 ≤ p) (hiota : Fintype.card iota = p + 1)
    (c : iota → ℕ) (hc : ∀ i, c i ≤ 2)
    (hcong : ∀ i, 2 * m ≡ c i [MOD p])
    (hsum : ∑ i, c i = 2 * m)
    (hm1 : 2 ≤ m) (hm2 : m ≤ p - 1) :
    2 * m = p + 1 := by sorry

-- blind_12 the S1/S3 congruence statement
theorem blind_12 {X : Type*} (r m e1 e2 a1 a2 b1 b2 : ℕ)
    (hr : Nat.Prime r) (hr3 : 3 ≤ r)
    (chi : X → ℕ) (hchi : ∀ x, chi x ≤ 1)
    (he1 : e1 ≤ 1) (he2 : e2 ≤ 1)
    (ha1 : a1 ≤ 1) (ha2 : a2 ≤ 1) (hb1 : b1 ≤ 1) (hb2 : b2 ≤ 1) :
    (∀ x0 : X,
      (∀ x, chi x + e1 ≡ m [MOD r]) →
      (∀ x, chi x + e2 ≡ m [MOD r]) →
      e1 = e2 ∧ (∀ x y, chi x = chi y) ∧ m ≡ e1 + chi x0 [MOD r]) ∧
    ((a1 + b1 ≡ m [MOD r]) →
     (a1 + b2 ≡ m [MOD r]) →
     (a2 + b1 ≡ m [MOD r]) →
     (a2 + b2 ≡ m [MOD r]) →
     a1 = a2 ∧ b1 = b2 ∧ m ≡ a1 + b1 [MOD r]) := by sorry

-- blind_13 the C2 divisibility statement
theorem blind_13 (r m : ℕ) (hr : Nat.Prime r) (hr2 : r ≠ 2)
    (hdiv : r ∣ 2 * m) :
    r ∣ m := by sorry

def colSum {q : ℕ} (row : Fin (2 * (q - 1)) → ℕ) (p : ℕ) : ℕ :=
  ∑ c : Fin (2 * (q - 1)), if c.val % 2 = p then row c else 0

-- blind_14 the array row total
theorem blind_14 (q m : ℕ) (hq : 2 ≤ q)
    (a : Fin (q + 1) → ℕ) (b : Fin 2 → ℕ)
    (t : Fin (q + 1) → Fin (2 * (q - 1)) → ℕ)
    (hrow : ∀ (i : Fin (q + 1)) (e : Fin 2),
      a i + b e + colSum (t i) ((e.val + i.val) % 2) = m)
    (i : Fin (q + 1)) :
    (∑ c : Fin (2 * (q - 1)), t i c) + 2 * a i + b 0 + b 1 = 2 * m := by sorry

-- blind_15 the array total size
theorem blind_15 (q m X : ℕ) (hq : 2 ≤ q)
    (a : Fin (q + 1) → ℕ) (b : Fin 2 → ℕ)
    (t : Fin (q + 1) → Fin (2 * (q - 1)) → ℕ)
    (hrow : ∀ (i : Fin (q + 1)) (e : Fin 2),
      a i + b e + colSum (t i) ((e.val + i.val) % 2) = m)
    (hX : 2 * X = q + 1)
    (hsum : (∑ i : Fin (q + 1), a i) + X * (b 0 + b 1) = 2 * m) :
    (∑ i : Fin (q + 1), a i) + X * (b 0 + b 1) +
      X * (∑ i : Fin (q + 1), ∑ c : Fin (2 * (q - 1)), t i c) =
      m * (q ^ 2 + 1) := by sorry

def GQFrame.regCountLine (F : GQFrame) (O : Finset F.Pt) (l : F.Line) : ℕ :=
  2 * (O.filter (fun P => F.onRel P l)).card

def GQFrame.regCountHyp (F : GQFrame) (O : Finset F.Pt) (H : F.Hyp) : ℕ :=
  (O ∩ F.hypPts H).card + (O ∩ F.hypPts (F.polar H)).card

-- blind_16 the regular-system count
theorem blind_16 (F : GQFrame) (m : ℕ) (O : Finset F.Pt)
    (hO : F.IsMOvoid m O) :
    (∀ l : F.Line, F.regCountLine O l = 2 * m) ∧
    (∀ H : F.Hyp, F.regCountHyp O H = 2 * m) := by sorry
```

In a few places, compound paragraphs in the text contained two closely coupled sub-claims under a single requested theorem identifier (`blind_5` for fixed lines and fixed hyperbolic lines, `blind_9` for the two $\varepsilon\in\{0,1\}$ polynomial identities together with their integer consequence, and `blind_12` for both the S1 and S3 congruence clauses, where the first clause also implicitly requires an element $x_0 \in X$). These were combined as conjunctions in the corresponding theorem statements. Similarly, in `blind_16`, `regCount` was split into `regCountLine` and `regCountHyp` on `F.Line` ("t.i. line") and `F.Hyp` respectively and joined by a conjunction.