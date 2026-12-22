**Verdict: minor revision.** The mathematics checks out in every place I could test it, but several labels contradict one another or the record, one short proof has a gap, and a few claims go beyond what was reproduced.

1. **F1 (major) — §§4–5 labels vs §13 status table.**
   - **What is wrong.** Remark 4.4 is labelled in its statement "solver output, Table 2; not re-run here", but the status table says "reproduced computation (Table 2)". Remark 5.5 is labelled "the existence clause is solver output … not re-run here", but the table says "existence clause reproduced computation (Table data)". Remark 5.2 says "author's computation", but the table says "prose + reproduced computation". VERIFICATION.md lists no re-run of Tables 1–3, nor of the transvection-invariant 5-ovoid of W(3,9).
   - **Why it matters.** The status table claims reproduction that did not happen.
   - **Fix.** Relabel all three rows as solver output / author's computation (not re-run).

2. **F2 (major) — §1.1, Theorem 1.1 and status table: stabiliser orders for q = 13, 17.**
   - **What is wrong.** The text says "the full stabiliser … is the prescribed cyclic group, of order 5, 17 and 29", inside a theorem block labelled reproduced computation. VERIFICATION.md states that the nauty stabiliser computations (`stab.py`, census13_stab.log) were not re-run. Only the q = 9 stabiliser order was reproduced, via `classify9_check.py`.
   - **Why it matters.** Two of the three stabiliser claims rest on unreproduced data but read as reproduced.
   - **Fix.** Label the orders 17 and 29 as author's nauty data, not re-run. Do the same for "at least thirteen inequivalent 5-ovoids" in §1.1, which rests on Proposition 8.3 (not re-run).

3. **F3 (minor) — §8.1, "A short proof for m = 3".**
   - **What is wrong.** The proof says "For v ∉ L₀ the line ℓ_v = ⟨v, Nv⟩ is a fixed hyperbolic line". This is false in type (2,2)⁺: there ℓ_v is t.i. whenever β(v,v) = 0. Two points u of L₀ arise only from such v.
   - **Why it matters.** The conclusion survives, but the argument as written does not cover those two points. For them, Lemma 3.1 on the fixed t.i. line gives 3 ≡ χ(u) (mod 3), hence χ(u) = 0.
   - **Fix.** Add this case explicitly. Corollary 9.3 depends on the argument.

4. **F4 (minor) — Proposition 8.3(b), final deduction.**
   - **What is wrong.** The text says the stabiliser has "order dividing 105, with elements of order 7 of type (C1) and elements of order 3 of type (S1) only". Elements of order 5 (type Irr) are not excluded: that search was undecided, and 5 divides 105.
   - **Why it matters.** "Only" contradicts the stated order bound.
   - **Fix.** Add "and elements of order 5 of type (Irr)".

5. **F5 (minor) — Proposition 8.6 and Corollary 9.3.**
   - **Unproved step.** "every element of order r is conjugate to an element of C" (Sylow r-subgroup cyclic and conjugate into C) is asserted without proof or citation. Corollary 9.3 uses it to exclude order 41.
   - **Unlabelled computational claims.** The surrounding text contains computational claims with no label: "there is a 5-ovoid of W(3,9) with an element of order 41", and "we solved the model for C … for every m". It also says the q = 25 and 29 searches "had found the same". `checkC.py` was not re-run.
   - **Fix.** Supply a one-line argument for the conjugacy (r ∤ q²−1, so a Sylow r-subgroup lies in a Singer-type torus) or cite one. Label the computations as solver output, not re-run.
   - **Status table.** The entry "the exclusions it implies were also proved by it (searched earlier)" is garbled; rewrite it.

6. **F6 (minor) — Proposition 9.5 label.**
   - **What is wrong.** The statement asserts "Every run ended with a 3-ovoid" with frequencies 97, 91, 109, 109, 103, 91. The replay gave 598/600 runs, with frequencies 96, 91, 108, 109, 103, 91. The status table says "re-run".
   - **Fix.** State that the proposition reports the author's experiment and that the replay is consistent but not identical. Label it "random experiment; author's run, replay partial" rather than "re-run".

7. **F7 (minor) — Theorem 9.2 timings.**
   - **What is wrong.** The proof table gives 319/959/165 s and second runs of 481/241/989 s. §13 and VERIFICATION.md give 456/602, 978/1148 and 185/225 s.
   - **Why it matters.** The block is labelled "re-run complete", but the printed times are the author's, not the reproduction's. The results agree; the provenance is unclear.
   - **Fix.** Say which runs the printed times belong to.

8. **F8 (minor) — §12 "Literature", §14, Introduction: reliance on unread sources.**
   - **What is wrong.** The following were not read or opened: [4] (metadata only), [3] (metadata only) and [6] (not read). Yet the Introduction cites [4, Section 9], the proof of Lemma 2.1(b) cites [4, Theorem 4.3], and the proofs of Theorems 8.2 and 8.4 rest on "m = (q+1)/2 [6]". The q-even claim "W(3,q) has ovoids and m-ovoids for every m [6]" is also cited to the unread [6]. The overlap-table phrase "the paper says [6] was not read either" is confused.
   - **Fix.** Either verify these pinpoint citations or mark each as relayed. Give a read source for the existence of (q+1)/2-ovoids (for example [9], where they are listed).

9. **F9 (minor) — §1.1 and §1.3 wording.**
   - **What is wrong.** §1.3 contains "used in the paper proofs of Theorems 5.1 and Proposition 9.4", which is ungrammatical. §12 writes the cost as "Σ_j (Σ_j c_j x_j − m)²", which has an index clash; §8.5 correctly writes Σ_j(Σ_i c_{ji}x_i − m)².
   - **Fix.** Correct both.

10. **F10 (informational) — Lean docstrings and statement scope.**
    - `Frame.lean` advertises a declaration `orbit_congruence` that does not exist.
    - The `ss_C1_congr` docstring says "fixes the hyperbolic line H pointwise", but the hypotheses do not assume this. §13 discloses the gap; the docstring should match.
    - `inv_I1_arith` carries an unused `_hq : Odd q`, which was excluded from ablation.
    - `array_total_size` concludes a weighted sum equals m(q²+1). Identifying that sum with |O| is prose, which §1.2 phrases as "gives |O| = m(q²+1)".
    - **Fix.** Tighten §1.2 accordingly. Otherwise the correspondence (prime-order form of Lemma 3.1, frame axioms as fields, arithmetic-only cores) is disclosed accurately.

11. **F11 (minor) — house format.**
    - The header line "Final version, 2026-12-21 … Lean pin is `fe38dea`" is a version token.
    - Proposition 9.5 and §13 mention "the compute host".
    - The abstract runs to roughly 380 words, which is long for an abstract. It contains no citations.
    - **Fix.** Remove the version and host tokens and shorten the abstract.

12. **Mathematics checked; no issue found:**
    - Lemma 2.1(c), including the χ(P) = 1 case of the second identity, which agrees after expansion.
    - Lemma 2.2.
    - Lemma 4.1 (μ = ±c).
    - Theorem 4.2.
    - Theorem 5.1: derivation of N₁, both factorisations, and the q = 2 solutions of Remark 5.2.
    - Theorem 5.3, Proposition 6.1, Theorem 6.2 and Corollary 6.3.
    - The fixed-structure counts in Tables 1–3 against the theory.
    - Line, point and orbit counts: 820, 2380, 5220, 140, 180, 6642 hyperbolic lines.
    - The symmetry and first moment (246 · 81) of all six hyperbolic-line lists.
    - Distinctness of the thirteen (0,1)-pairs in Proposition 8.3.
    - Proposition 9.1 counts: 172/164, 352/340, 596/580, and q(q²−1).
    - Group orders in Theorem 9.2: 28800, 5760, 192/32/288, and 30 + 180 = 210.
    - All arithmetic in Proposition 9.4.
    - |PGSp(4,9)|.
    - Table 6.
    - Corollary 10.2 parameters.

13. **Battery and inventories checked; no issue found:**
    - Lean battery numbers in §13 against VERIFICATION.md: 42 declarations, 33 gated, mutants 98/97/1, probes 29 + 13, ablation 84/82/2, layer 8 at 2/42 disclosed as a coverage hole.
    - Declaration and line counts.
    - Cross-reference numbering (inventory 1).
    - References cited both ways.
    - The interpretation-gap paragraphs (§1.3, §13), which do not overclaim.