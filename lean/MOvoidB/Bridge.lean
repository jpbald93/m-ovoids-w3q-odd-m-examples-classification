import MOvoidB.Congruence
import MOvoidB.Arrays
import MOvoidB.Regular

/-!
# `MOvoidB.Bridge`: definition bridges (layer 10)

Bridges between the local definitions of `MOvoidB.Frame` and `MOvoidB.Congruence` and the
informal notions of the paper: `IsMOvoid`, `linePts`, `colPts`, `hypPts`, `nP_eq`,
`hyp_sum`, `fixed_line_ti`, `regCount`.
-/

open Finset

namespace MOvoidB

namespace Frame

variable {q : ℕ} (G : Frame q)

/-- `IsMOvoid m O` is the definition: every t.i. line meets `O` in exactly `m` points. -/
lemma bridge_IsMOvoid {m : ℕ} {O : Finset G.Pt} :
    G.IsMOvoid m O ↔ ∀ l : G.Line, (O ∩ G.linePts l).card = m := Iff.rfl

/-- `linePts l` is the set of points of the line `l`. -/
lemma bridge_linePts (l : G.Line) :
    G.linePts l = univ.filter (fun P => G.on P l) := rfl

/-- `colPts P` is `P^⊥`: the points collinear with `P`, including `P`. -/
lemma bridge_colPts (P : G.Pt) :
    G.colPts P = univ.filter (fun Q => G.col P Q) := rfl

/-- Lemma 2.1(a) restated: `n_P + q χ(P) = m(q+1)`. -/
lemma bridge_nP_eq {m : ℕ} {O : Finset G.Pt} (hO : G.IsMOvoid m O) (P : G.Pt) :
    (O ∩ G.colPts P).card + q * (if P ∈ O then 1 else 0) = m * (q + 1) :=
  G.nP_eq hO P

/-- Lemma 2.1(b) restated: `|H ∩ O| + |H^⊥ ∩ O| = 2m`. -/
lemma bridge_hyp_sum {m : ℕ} {O : Finset G.Pt} (hO : G.IsMOvoid m O) (H : G.Hyp) :
    (O ∩ G.hypPts H).card + (O ∩ G.hypPts (G.polar H)).card = 2 * m :=
  G.hyp_sum hO H

/-- Lemma 3.1 restated: the fixed-point congruence on a fixed t.i. line. -/
lemma bridge_fixed_line_ti {m p : ℕ} [Fact p.Prime] {l : G.Line} (σ : Equiv.Perm G.Pt)
    (hσ : σ ^ p = 1) (hl : ∀ x, x ∈ G.linePts l → σ x ∈ G.linePts l)
    {O : Finset G.Pt} (hO : G.IsMOvoid m O) (hσO : ∀ x ∈ O, σ x ∈ O) :
    ((O ∩ G.linePts l).filter (fun x => σ x = x)).card ≡ m [MOD p] :=
  G.fixed_line_ti (l := l) σ hσ hl hO hσO

/-- Corollary 10.2 restated: `regCount O x = 2m` at every point `x` of the Klein quadric. -/
lemma bridge_regCount {m : ℕ} {O : Finset G.Pt} (hO : G.IsMOvoid m O)
    (x : G.Line ⊕ G.Hyp) : G.regCount O x = 2 * m :=
  G.klein_regular hO x

end Frame

end MOvoidB
