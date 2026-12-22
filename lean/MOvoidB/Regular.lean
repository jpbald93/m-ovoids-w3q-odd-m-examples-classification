import MOvoidB.Frame

/-!
# `MOvoidB.Regular`: regular systems (Corollary 10.2)

The points of the Klein quadric `Q+(5,q)` are the lines of `PG(3,q)`: the t.i. lines
(`G.Line`) and the hyperbolic lines (`G.Hyp`).  An m-ovoid `O` of `W(3,q)` gives two families
of generators: the stars of the points of `O` and the planes `P^⊥`, `P ∈ O`.  Through a point
`x` of `Q+(5,q)` there are `|O ∩ x| + |O ∩ x^⊥|` of them, which is `2m`: `klein_regular`.
-/

open Finset
open scoped BigOperators

namespace MOvoidB

namespace Frame

variable {q : ℕ} (G : Frame q)

/-- The number of generators of the Klein quadric through the point `x` of `Q+(5,q)`
corresponding to a line (`Sum.inl`, a t.i. line) or a hyperbolic line (`Sum.inr`):
points `P ∈ O` with `P ∈ x` (stars) plus points `P ∈ O` with `x ⊆ P^⊥`, i.e. `P ∈ x^⊥`. -/
def regCount (O : Finset G.Pt) : G.Line ⊕ G.Hyp → ℕ
  | Sum.inl l => (O ∩ G.linePts l).card + (O ∩ G.linePts l).card
  | Sum.inr H => (O ∩ G.hypPts H).card + (O ∩ G.hypPts (G.polar H)).card

/-- Corollary 10.2: an m-ovoid of `W(3,q)` gives a `2m`-regular system of the Klein
quadric `Q+(5,q)` with respect to points. -/
theorem klein_regular {m : ℕ} {O : Finset G.Pt} (hO : G.IsMOvoid m O)
    (x : G.Line ⊕ G.Hyp) : G.regCount O x = 2 * m := by
  rcases x with l | H
  · simp only [regCount, hO l]
    ring
  · exact G.hyp_sum hO H

/-- The dual notion: a set of lines meeting the star of every point in `m` lines.  In the
dual quadrangle `Q(4,q) ≅ W(3,q)^d` this is an `m`-regular system with respect to points
(Corollary 10.1).  Duality identifies `m`-ovoids of `W(3,q)` with `m`-regular systems of
`Q(4,q)`; it does not identify them with `m`-ovoids of `Q(4,q)`. -/
def IsDualRegularSystem (S : Finset G.Line) (m : ℕ) : Prop :=
  ∀ P : G.Pt, (S.filter (fun l => G.on P l)).card = m

end Frame

end MOvoidB
