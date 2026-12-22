**Verdict: minor revision** — I found no false numbered statement, and the Lean statements match what Sections 1.2 and 13 say of them, but several labels, record statements and prior-art claims say more than the records support, and the completeness half of Theorem 1.1(a) rests on one uncertified solver pipeline.

**F1 (minor, substantive) — Theorem 9.2 / Theorem 1.1(a), title.** "exactly six" rests on CP-SAT enumerations "without a certificate", all produced by one script (`classify9.py`) with one encoding of the lex-leader constraints. The second runs change representatives and seed, not the implementation; Proposition 9.5 is only a sampling check. Cases (A1) and (B) are pure infeasibility problems, so they can be certified as the Table 3 cells were. Fix: (i) export (A1) and (B) to CNF and check a DRAT proof; (ii) for (A2), add blocking clauses for the 5760-element orbits of the six solutions and certify UNSAT, or run a second independent enumeration (different solver, different symmetry breaking); (iii) until then keep "computer-assisted, uncertified" in the title-level claim, not only in the label.

**F2 (minor) — Abstract, §1, §14: priority claims.** "the first m-ovoid with m odd and m ≠ (q+1)/2 … was given in a companion paper" and the title's "new examples" are unhedged. §12 says the search "was short", "no citation index was used", and "specialists … may know such examples". Fix: "to our knowledge" in the abstract, or remove "first".

**F3 (minor) — §1, §2, §12, §14: pinpoint citations to unread sources.** "[4, Section 9]", "[4, Theorem 4.3]", the 2-ovoid partition "[4]", and existence for m = (q+1)/2 and for q even "[6]" are used in Theorems 8.2, 8.4 and Table 6. Yet §14 says [4] "full text was not opened", [3] "metadata only", [6] "not read". The gate marks the [3], [4] identities EXISTS-FULL, so the overlap is conceded, but the theorem and section numbers are unverified. Fix: read [3], [4], [6] and confirm the numbers, or drop the pinpoints and say so. Also compare Theorems 4.2(b),(c), 5.3 and 6.2(S2) at m = (q+1)/2 with the stabilisers determined in [6], as §12 itself says should be done.

**F4 (minor) — dependence on [2].** Table 6 (the columns for q ≡ 3 mod 4), Corollary 10.1, §7.2, the "∗/c" reading of Table 3 and the 3-ovoid of W(3,9) all rest on "[2] … draft, December 2026", labelled "cited". The status key defines cited as "a proof quoted from [2] or from a published paper", which puts an unrefereed, unlocatable draft on the same footing as the literature. Fix: give a retrievable identifier for [2], or label these entries "cited from unpublished companion draft [2]".

**F5 (minor) — Propositions 8.1(a), 8.3(a),(b), §12 "What is not certified".** Several exclusions labelled solver output follow from Theorem 6.2, so "with two exceptions, now proved by hand" undercounts.
- Order 25 at q = 9, m = 3: the group contains elements with eigenvalues {λ, λ⁻¹, λ, λ⁻¹} and {λ, λ⁻¹, λ², λ⁻²}, of types (C3) and (C2), which force 5 | m.
- Order 49 at q = 13, m = 3 and m = 5: it contains a (C2) element, forcing 7 | m. Proposition 8.3(b) lists "the group of order 49" as a search result and then proves the exclusion itself a few lines later.
- Order 21 at q = 13, m = 5: the order-3 generator is of type (S1); 5 ≡ 2 (mod 3) forces e = f = 1, so the fixed line lies in O and the other line carries 2m − q − 1 = −4 points. In fact no element of order 3 stabilises a 5-ovoid of W(3,13).

Fix: relabel these clauses "prose (Theorem 6.2); also solver output" and update §12.

**F6 (minor) — §8.1, short proof, last sentence.** "(For m = 5 such elements do occur, Section 12.)" follows "type (2,2), with either form of β". For m = 5 the isotropic form is impossible: Lemma 3.1 on a t.i. line ⟨v, Nv⟩ gives χ(u) ≡ 5 ≡ 2 (mod 3). Section 12 supports only "one class of order 3", unnamed. Fix: "for m = 5 elements with β anisotropic occur; β isotropic is excluded by Lemma 3.1", and name the class in §12.

**F7 (minor) — §13, hypothesis ablation row.** "hypotheses with underscore-prefixed names … are not submitted to the test", yet the same row reports `colSum_split` `_hN : 0 < N` as tested and unused. The source also shows `_hO`, `_hq` (so "q odd" is not used by `inv_I1_arith`) and `_h22` are unused. The record's coverage, "21 declarations" of 42, is not in the paper. Fix: state the selection rule correctly, list all five unused hypotheses, add "21 of 42 declarations".

**F8 (minor) — §1.2 vs §3, Lemma 3.1.** §1.2 and the `Orbit.lean` docstring say the prime-order form "is the form in which the paper uses the lemma". §3 says other uses "rely on its prose form", so the two sections disagree. §3's own list is also off: the transvection of Proposition 9.4 has order 3, which is the prime case. The status-table row "Lean in the prime-order form used" hides that the stated lemma (group H, modulus d) is prose. Fix: one consistent sentence; status row "Lean (single permutation, prime order); general statement prose".

**F9 (minor) — labels of Corollaries 4.3, 5.4, 6.3.** The in-text labels begin "Lean: the clauses … recombined/combined; prose", but there is no Lean declaration for any of them and the status table says "prose deduction". Fix: label them "prose (from partially formalised Theorem …)".

**F10 (minor) — labels of Theorems 1.4 and 6.2.** "the congruence clauses Lean (`ss_S1_congr`, `ss_S3_congr`, …, `ss_C2_dvd`, …)" overstates. In `ss_S1_congr` and `ss_S3_congr` the congruences are hypotheses; `ss_C2_dvd` is only "r ≠ 2, r ∣ 2m ⇒ r ∣ m" and is never composed with `fixed_pair_congr`; (S2) has no declaration. Only (C1) and (C3) are derived in the frame. §13 says this; the theorem labels do not. Fix: "(C1), (C3) Lean in the frame; (S1), (S3), (C2) arithmetic from assumed congruences; (S2) prose".

**F11 (minor) — status table, Corollary 9.3 and Theorem 1.1(a) rows.** The Corollary 9.3 row reads "prose", while the statement label says "conditional on Theorem 9.2 (solver output)" and §1.3 lists it among computational contents. The Theorem 1.1(a) row says the orders 17 and 29 are "stated in Theorem 1.1"; they are stated in the paragraph after it. Fix both rows.

**F12 (minor) — STATEMENT_SHEET vs paper pin.** The sheet says "pin `fe38dea`" and "commit `fe38dea`"; the paper's pin is `8082858`, and layer 11 claims the sheet "carries the correspondence" at the pinned commit. The battery (layers 4–9) also ran at `fe38dea`, with only `gate.sh` and `tamper.sh` re-run at `8082858`. The §13 prose says so, but the table does not. Fix: re-issue the sheet at `8082858`; add "(run at `fe38dea`)" to the layer 4–9 rows.

**F13 (minor) — §13, last sentence of the reproduction record; Proposition 9.5.** "No re-run failed to reproduce its claim" sits beside "Every run ended with a 3-ovoid" (598/600 in the replay). The two missing seeds account exactly for 97→96 and 109→108, so nothing is wrong in substance. Fix: "no re-run contradicted a claim; Proposition 9.5's 'every run' was reproduced for 598 of 600 seeds (time limit)". Also "two seeds each" in the Theorem 9.2 status row: VERIFICATION.md records "second runs" only, not different seeds or representatives for the replay.

**F14 (minor) — timings.** §1.1 says "in less than half an hour"; this holds for the author's first runs (1443 s), but the replays took 1619 s and 1975 s. Fix: "about half an hour".

**F15 (minor) — §12 vs §10 labels.** "Corollaries 10.1 and 10.2 do not depend on [7]" contradicts the Corollary 10.1 label "the equivalence with m-ovoids is [7]", the Corollary 10.2 label "the lift … is [7, Theorem 3.3(2)]", and the status row "cited [2], [7]". Fix: state once that the proofs are self-contained (duality; the count in the proof) and that [7] is cited for attribution.

**F16 (minor) — §14 completeness.** Three items "read in full" (arXiv:2403.11188, 2406.03043, 2409.11131) are neither identified nor in the references or the overlap table. Refs [8] and [9] lack page or article numbers. I could not confirm overlap, but the recent "modular equality" papers on m-ovoids and Cameron–Liebler classes are the natural comparison for a parity obstruction and are not in the table; say whether they were examined. The row "[6] (not read) … the paper says [6] was not read either" refers to the paper in the third person.

**F17 (minor) — availability.** "no public repository or DOI is assigned yet"; the supplement is "shared with the companion paper", and the Lean tree is identified only by a commit hash. A reader cannot check Theorem 9.2, Propositions 8.1–8.5 or the Lean claims. Fix: deposit and cite before publication.

**F18 (minor) — presentation and house format.**
- Process residue in the scientific text: the header line "Final version, 2026-12-21. House format of the author's manuscript … layers 1–9 … layer 13" (a version token and pipeline jargon); "now proved by hand"; "no longer uses the solver"; "In the last round of computations"; "The following paragraph is the draft's account"; "References keep the draft numbering"; "on the compute host".
- §12 literature paragraph mixes "the draft's search read" with "we found"; §1 says "Section 12 says what our search … covered" although §14 is now the authority; the §1 roadmap stops at Section 12.
- §12 heading "**Section 8.1.**" covers the q = 13 material of §8.2. The sentence "(and when it was stopped after 12 minutes …" is garbled.
- §9 intro: "all searches of this section were made" in the model of Proposition 9.1, but the transvection search of Proposition 9.4 uses a different orbit model.
- Symbol clashes: in Proposition 9.4, `a` is both the transvection scalar and the line count "a = 2m − ε − 3k". N is the nilpotent, the norm, N₁ and N(H); H is a group in Lemma 3.1 and §9, a quadric H_ν, and a hyperbolic line in Lean.
- §1.3: "Theorems 5.1 and Proposition 9.4".
- The proof of Proposition 9.4 ends with search reports; move them out of the proof.
- The abstract runs to roughly 340 words by my estimate (check the house limit) and states "the stabiliser is cyclic of prime order 5, 17, 29" without the caveat that 17 and 29 are un-rerun nauty data.
- TeX-style carets and braces remain in running text (e.g. "β^{q²+1} = x^{q⁴−1}", "c_{ji}", "≤_lex").
- British spelling: checked; no issue beyond published titles.

**F19 (informational) — (A) mathematics, what was checked.**
- I re-derived Lemma 2.1(a)–(c), Lemma 2.2, Lemma 4.1 and Theorem 4.2.
- Theorem 5.1: N₁ = m(q−1) + ε, both factorisations, the q = 2 solutions of Remark 5.2.
- Formula (2), the Jordan-type discussion and Theorem 5.3; Proposition 6.1 (including the r = 3 case of "r ∤ 4") and Theorem 6.2.
- Proposition 8.6: θ^{q²} = −θ, σ of type (I2), the list of q ≤ 29 with (q²+1)/2 prime.
- Proposition 9.1: line count q(q²−1), the kernel order, gcd(q+1, 2(q−1)) = 2, and the unknown/equation counts 172/164, 352/340, 596/580 and 1752.
- Theorem 9.2: orders 28800 and 5760; |S| = 192, 32, 288; Baer-subline orbits 30 and 180.
- Proposition 9.4: all four arithmetic cases.
- Corollary 9.3 with the short m = 3 argument; Corollaries 10.1 and 10.2.

No error found.

**F20 (informational) — (A)/(D) numbers, what was checked.**
- All fixed-point and fixed-line counts in Tables 1–3 against the types, and every ∗/E/c entry against Theorems 4.2, 5.1, 5.3, 6.2; all consistent.
- The six hyperbolic-line lists each sum to 6642, satisfy Σk(k−1)n_k = 55350, and have the residues mod 5 forced by a stabiliser of order 5.
- The 13 pairs in Proposition 8.3(a) are distinct and all multiples of 17.
- gᵀJg = J for both printed matrices; h has determinant 1 and a trace of order-5 type.
- Tables 4 and 5 have 50 and 70 entries; the row-parity pattern in Table 7 (2+2 where a_i = 1, 3+3 where a_i = 0) holds on the 37 rows sampled, including every a_i = 0 row.
- Table 6 against the text; group orders and prime divisors for q = 3, 5, 7, 9, 13, 17.
- Lean line counts (1,027), the 42 declarations, the 13 hypothesis-free statements, and the `Bridge.lean`, `Regular.lean` and `Frame.lean:29` anchors against the printed sources.
- Inventory 1 (numbering and cross-references): no duplicate or dangling number.

No issue beyond F7 and F11–F14.

**F21 (informational) — (B), (G), (H).**
- (B): `nP_eq`, `hyp_sum`, `card_modEq_fixed`, `fixed_*`, `inv_*`, `root_*`, `type4_*`, `type22_minus`, `ss_*`, the `Arrays` lemmas and `klein_regular` say what §13 and the statement sheet say. The abstract `Frame`, its unproved consistency, the (e+i)%2 encoding, natural-number weights, and `regCount` on `Line ⊕ Hyp` are all disclosed. No issue beyond F8–F10.
- (G): the reproduction record is coherent with the text for Theorems 8.2, 8.4, Table 7, Theorem 9.2, Propositions 9.4 and 9.5. No issue beyond F1, F13, F14.
- (H): the interpretation gap, the 2-of-42 layer-8 coverage hole, and the nature of the bridges and the blind comparison are stated plainly. No issue.