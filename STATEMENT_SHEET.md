# STATEMENT SHEET — PaperMOvoidB (paper ↔ Lean correspondence, pin `8082858`)

Pinned tree: `lean/` (commit `8082858`; battery layers 4–9 run at the first pin `fe38dea`, the later commits `c6156bc` and `8082858` being comment-only docstring corrections), modules `MOvoidB.Frame`, `MOvoidB.Orbit`, `MOvoidB.Congruence`, `MOvoidB.Arrays`, `MOvoidB.Regular`, `MOvoidB.Bridge`.
Every Lean declaration named below exists at the pinned commit; line anchors are in `PAPER.md` §13.

## Formalised (Lean)

`Frame q` (`Frame.lean:29`): an abstract finite generalised quadrangle of order `(q,q)`
with `2 ≤ q`, incidence `on`, collinearity `col`, the GQ counting axioms (`n_ptsOnLine`,
`n_linesThrough`, `unique_line`, `gq_axiom`, `card_pt`, `card_line`) as fields, a type `Hyp`
of hyperbolic lines (`hypPts`, `hyp_card`, `hyp_noncol`) with a polarity `polar`
(`polar_invol`, `polar_disjoint`, `polar_mem`, `hyp_dichotomy`); `Hyp` is not required to
enumerate all the non-t.i. lines of a projective space. `linePts`, `linesThrough`,
`colPts`, `IsMOvoid m O := ∀ l, (O ∩ linePts l).card = m`.

| paper item | Lean declaration | statement |
|---|---|---|
| size of an m-ovoid | `ovoid_size` (`Frame.lean:126`) | `IsMOvoid m O → O.card = m * (q²+1)` |
| Lemma 2.1(a) | `nP_eq` (`Frame.lean:159`) | `(O ∩ colPts P).card + q * (if P ∈ O then 1 else 0) = m * (q+1)` |
| Lemma 2.1(b) | `hyp_sum` (`Frame.lean:237`) | `(O ∩ hypPts H).card + (O ∩ hypPts (polar H)).card = 2*m` |
| Lemma 3.1 (core) | `card_modEq_fixed` (`Orbit.lean:42`), `inv_mem_of_mem` (`Orbit.lean:21`) | for a permutation σ of a finite type with σ^p = 1 (p prime) and a σ-invariant `A`: `(A.filter (fun x => σ x = x)).card ≡ A.card [MOD p]` |
| Lemma 3.1 (t.i. line) | `fixed_line_ti` (`Congruence.lean:30`) | σ^p=1, σ stabilises `l` and `O`, `IsMOvoid m O` ⇒ `|O ∩ Fix σ on l| ≡ m [MOD p]` |
| Lemma 3.1 (hyperbolic line) | `fixed_line_hyp` (`Congruence.lean:42`) | σ^p=1, σ stabilises the hyperbolic line `hypPts H` and `O` ⇒ |(O ∩ hypPts H) ∩ Fix σ| ≡ |O ∩ hypPts H| [MOD p] |
| formula (1) | `fixed_pair_congr` (`Congruence.lean:54`) | `|O ∩ F| + |O ∩ F'| ≡ 2m [MOD p]` for a hyperbolic line and its polar (stability of both lines assumed) |
| Theorem 4.2(a) | `inv_caseF_even` (`Congruence.lean:69`) | involution without fixed points, stabilising `O` and a t.i. line ⇒ `Even m` |
| Theorem 4.2(b) arithmetic | `inv_I1_arith` (`Congruence.lean:87`) | χX, χY ≤ 1, χX(x)+χY(y) ≡ m (mod 2) for all x,y, |X| = |Y| = q+1, sums add to 2m ⇒ (m even ∧ sums in {0,0} or {q+1,q+1}) ∨ (m odd ∧ 2m = q+1). The placement of O on ℓ, ℓ⊥ is not formalised |
| Theorem 4.2(c) arithmetic | `inv_I2_arith` (`Congruence.lean:137`) | b : X ≃ Y, |X| = q+1, χX(x)+χY(bx) ≡ m (mod 2), m odd, sums add to 2m ⇒ 2m = q+1 (only this equality; the all-or-none placement is not formalised) |
| Theorem 5.1 identities | `root_identity_zero`, `root_identity_one` (`Congruence.lean:161`, `:168`) | the two differences of the second-moment identity factor as printed (over ℤ) |
| Theorem 5.1 arithmetic conclusion | `root_group_conclusion` (`Congruence.lean:177`) | ℤ, 3 ≤ q, 0 ≤ m ≤ q+1, ε ∈ {0,1}, N1 = m(q−1)+ε, b = 2m−ε, n = m(q+1)−qε, second-moment identity ⇒ m = 0 ∨ m = q+1 |
| Theorem 5.3 types (4), (2,2)+ | `type4_congr` (`Congruence.lean:209`), `type4_nontrivial` (`Congruence.lean:235`) | m ≡ e (mod p), e ∈ {0,1}, m ≤ p+1, p ≥ 3 ⇒ m ∈ {0,1,p,p+1}; 2 ≤ m ≤ p−1 impossible |
| Theorem 5.3 type (2,2)− | `type22_minus` (`Congruence.lean:243`) | c : ι → {0,..,2}, |ι| = p+1, 2m ≡ c(i) (mod p), Σ c = 2m, 2 ≤ m ≤ p−1, p ≥ 3 ⇒ 2m = p+1 (the pointwise conclusion c(u) = 1 is not exported) |
| Theorem 6.2 (S1) | `ss_S1_congr` (`Congruence.lean:270`) | χ ∈ {0,1}, e1,e2 ∈ {0,1}, χ(x)+e_i ≡ m (mod r), r prime ≥ 3 ⇒ e1 = e2 ∧ χ constant ∧ m ≡ e1 + χ(x₀) |
| Theorem 6.2 (S3) | `ss_S3_congr` (`Congruence.lean:293`) | a1,a2,b1,b2 ∈ {0,1}, r prime ≥ 3, (a1+b1), (a1+b2), (a2+b1) ≡ m (mod r) (a fourth hypothesis (a2+b2) ≡ m is in the signature but unused) ⇒ a1 = a2 ∧ b1 = b2 ∧ m ≡ a1+b1 (mod r) |
| Theorem 6.2 (C1) | `ss_C1_congr` (`Congruence.lean:310`) | σ^r = 1 stabilising `polar H` and fixing no point there (not pointwise fixation of H) and stabilising the m-ovoid O ⇒ r ∣ |O ∩ H⊥| and |O ∩ H| ≡ 2m [MOD r] |
| Theorem 6.2 (C2) | `ss_C2_dvd` (`Congruence.lean:337`) | r prime, r ≠ 2, r ∣ 2m ⇒ r ∣ m (odd-prime cancellation); Theorem 6.2 (S2) has no separate Lean declaration (prose) |
| Theorem 6.2 (C3) | `ss_C3_dvd` (`Congruence.lean:347`) | σ^r = 1 stabilising a t.i. line with no fixed point on it, stabilising O ⇒ r ∣ m |
| Prop 9.1 (iii) counting | `colSum_split` (`Arrays.lean:29`), `array_row_total` (`Arrays.lean:46`) | the two parity classes split the columns; `Σ_c t(i,c) + 2 a_i + b_0 + b_1 = 2m` for a row equation |
| Prop 9.1 / ovoid size | `array_total_size` (`Arrays.lean:62`) | 2X = q+1, `Σ a + X(b₀+b₁) = 2m`, row equations ⇒ `Σ a + X(b₀+b₁) + X Σ t = m(q²+1)` |
| Cor 10.2 | `klein_regular` (`Regular.lean:30`) | `regCount O x = 2m` for every x : `G.Line ⊕ G.Hyp` (the t.i. and hyperbolic lines of the frame; the identification with the points of Q+(5,q) is prose) |
| Cor 10.1 (dual notion) | `IsDualRegularSystem` (`Regular.lean:41`) | generic predicate on the lines of a frame: a set of lines meeting the star of every point in m lines; no dual frame or transport theorem is implemented |
| layer 10 | `Bridge.lean:22,26,30,34,39,44,51` | `bridge_IsMOvoid`, `bridge_linePts`, `bridge_colPts`, `bridge_nP_eq`, `bridge_hyp_sum`, `bridge_fixed_line_ti`, `bridge_regCount` |

## Not formalised

Lemma 2.1(c); Lemma 2.2 (cited [11, 3.4.1]); Lemma 4.1 and Proposition 6.1 (classifications of
elements of prime order — prose linear algebra); the line-structure arguments inside the
proofs of Theorems 4.2, 5.1, 5.3 and 6.2 (the Lean theorems are the congruences and the
arithmetic conclusions); the construction of the array model of Proposition 9.1 and the
array-to-ovoid equivalence; Table 7 (reproduced computation); Theorem 9.2 (reproduced
computation, solver output); Corollary 9.3; Proposition 9.4; Proposition 9.5; Tables 1–3,
Table 6; Propositions 8.1, 8.3, 8.5, 8.6; Theorems 8.2, 8.4; Corollary 10.1 (cited [2], [7]);
open problems.

## Status labels used in the paper

Lean; reproduced computation; solver output; cited; prose; open.
