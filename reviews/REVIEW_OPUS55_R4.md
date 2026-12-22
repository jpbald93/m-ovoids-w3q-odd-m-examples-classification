**Verdict: minor revision.** The mathematics checks out where I could test it, and the Lean correspondence is honestly disclosed; the remaining problems are labelling, dependence on unread or unrefereed sources, and a few inconsistencies between the text and the records.

1. **F1 (minor) — §9, Corollary 9.3, and §12 "What is not certified".**
   - *Problem.* The label "(*prose; the rank-2 exclusion at m = 3 is the short argument of Section 8.1*)" omits that the proof invokes Theorem 9.2 ("If 5 divides |G|, Theorem 9.2 applies"). Theorem 9.2's completeness rests on solver output.
   - Conversely, §12 says "Corollary 9.3 rests in addition on the solver output behind Proposition 8.1(c)". The printed proof replaces 8.1(c) by the hand argument, so this sentence contradicts the proof.
   - *Why it matters.* The corollary is labelled as if it were solver-free.
   - *Fix.* Label Corollary 9.3 "prose, conditional on Theorem 9.2 (solver output)" in the statement and in the §13 table. Change the §12 sentence to refer to Theorem 9.2 rather than 8.1(c).

2. **F2 (minor) — Theorem 9.2 statement label.**
   - *Problem.* The label reads "(*computer-assisted; reproduced computation: …*)". The non-existence half ("exactly six") is solver output without certificate; the proof itself says so ("That the enumerations are complete rests on the solver").
   - *Fix.* Add "completeness: solver output" to the statement label and to Theorem 1.1(a), matching the §13 row.

3. **F3 (minor) — §13 status table, row "Theorem 1.1(a) / Theorem 9.2".**
   - *Problem.* This row carries "the stabiliser orders 17 and 29 of the q = 13, 17 examples (Theorem 1.1) are author's nauty data, not re-run". Those orders belong to 1.1(b),(c).
   - The Introduction states as fact "the full stabiliser … is the prescribed cyclic group, of order 5, 17 and 29" without a label.
   - *Fix.* Move the caveat to the 1.1(b),(c) rows. Mark the stabiliser sentence in §1.1 "(nauty, author's data, not re-run)".

4. **F4 (minor) — Section 7, legend and Table 3.**
   - *Problem.* "c means excluded by the computer search only … where [2, Theorem 1.1] also excludes the cell, as for the complements at m = 5". Since q = 7 ≡ 3 (mod 4), [2, Theorem 1.1] also excludes the m = 3 cells, and every other odd-m cell. Section 7.2 half-acknowledges this.
   - *Fix.* Mark all four c cells of Table 3 as excluded by [2] (e.g. "c, [2]"), or state in the legend that every odd-m cell of Table 3 is excluded by [2].

5. **F5 (minor) — §1, §8.2, §8.3, Table 6, §12 "Literature", §14.**
   - *Problem.* Existence for even m (partition into 2-ovoids, [4]) and for m = (q+1)/2 ([6]) underpins:
     - the "consequently every m" clauses of Theorems 8.2 and 8.4;
     - Table 6;
     - the sentence "For q even … m-ovoids for every m [6]".
   - Yet §14 records [4] as metadata only and [6] as "not read".
   - The attribution of the q-even statement to [6] is unverified.
   - *Why it matters.* Cited results that the authors have not read support numbered conclusions.
   - *Fix.* Read [4] and [6] and confirm the exact theorem numbers, or re-attribute. For q even, the elliptic-quadric ovoid partition is classical and could be cited from [11].

6. **F6 (minor) — reliance on unrefereed drafts [1], [2].**
   - *Problem.* Table 6, Section 7, Corollary 10.1 and the q = 9 example all rest on [2], an unpublished draft by the same author. Table 6's "none for m =" column for q = 7, 11, 19, 23 is entirely [2].
   - *Fix.* State in §1 and in the Table 6 caption that these entries are conditional on the companion paper. Alternatively, include the parity proof or a precise pointer to its status.

7. **F7 (minor) — Corollary 10.1/10.2 labels vs §12.**
   - *Problem.* Corollary 10.1's label says "the equivalence with m-ovoids is [7]". §12 says "Corollaries 10.1 and 10.2 do not depend on [7]".
   - In addition, the §13 table lists Corollary 10.2 as "Lean (`klein_regular`)". `regCount` on a t.i. line is defined as `|O∩l| + |O∩l|`, which encodes ℓ⊥ = ℓ by definition. No generator or Klein correspondence is modelled.
   - *Fix.* Label 10.1 "duality, prose (also noted in [7])". Label 10.2 in the table "count identity Lean (= `hyp_sum`); generators and correspondence prose".

8. **F8 (minor) — §12 "What is not certified" vs records.**
   - *Problem.* The text says "That … the thirteen 5-ovoids of Proposition 8.3(a) are pairwise inequivalent is certified by the numbers of hyperbolic lines given there, and each of these sets was checked by an independent program". The thirteen sets are not printed, and VERIFICATION.md lists no re-run of the q = 13 census or of `verify.c` on them.
   - *Why it matters.* As written, this reads as verified-in-this-revision.
   - *Fix.* Say "certified in the author's logs (not re-run)", consistent with the label of Proposition 8.3.

9. **F9 (minor) — Proposition 9.5 and the following paragraph.**
   - *Problem.* "the model has exactly 34560 solutions with m = 3" is stated as fact. It depends on the completeness of Theorem 9.2 (solver output) and on the nauty stabiliser orders, but carries no label.
   - *Fix.* Prefix "By Theorem 9.2 (solver output) …".

10. **F10 (minor) — Frame scope, §1.2 and §13.**
    - *Problem.* The phrase "its hyperbolic lines and the polarity on them as structure fields" overstates the axioms. `Frame.Hyp` is an arbitrary polarity-closed family satisfying `polar_mem`/`hyp_dichotomy`, possibly empty or a proper subfamily.
    - Nothing forces it to be all hyperbolic lines. That property is needed for Lemma 2.1(c) and Theorem 5.1, which are prose anyway.
    - The Lean results remain correct as weaker statements.
    - Separately, no satisfiability witness for `Frame q` exists (layer 8: 2/42 statements; no instance). The theorems are therefore not shown to be non-vacuous.
    - *Fix.* Say "a family of hyperbolic lines closed under a polarity". Add one sentence that consistency of the `Frame` axioms is not established in Lean.

11. **F11 (minor) — Lean docstrings vs code.**
    - The `ss_C1_congr` docstring says "σ … fixes the hyperbolic line H pointwise". The hypotheses only require stability of H⊥ with no fixed point there; §13 states this correctly.
    - The `Frame.lean` module docstring lists "`orbit_congruence`", which does not exist (the result is `card_modEq_fixed` in `Orbit.lean`).
    - *Fix.* Correct both docstrings and re-pin.

12. **F12 (informational) — VERIFICATION.md, census line.**
    - *Problem.* It says the counts "differ by at most 1 in three classes". Comparing 97/109 with 96/108, only two classes differ.
    - The paper itself does not repeat the error.
    - *Fix.* Correct the record.

13. **F13 (minor) — presentation and house format.**
    - Verification narrative intrudes into the mathematics:
      - replay timings inside the proof of Theorem 9.2;
      - "the draft's account … relayed from the draft" in §12 "Literature";
      - "on the compute host" in the Proposition 9.5 label.
    - The header begins "Final version, 2026-12-21", a version token.
    - The abstract is unusually long (~380 words).
    - §12 refers to "(Section 14)" for the verification of literature claims; this should be §14 Prior art, so the reference is acceptable, but the duplication of §12 "Literature" and §14 is confusing.
    - *Fix.*
      - Move the replay data to §13.
      - Rewrite §12 "Literature" in the authors' voice or merge it into §14.
      - Drop "Final version".
      - Shorten the abstract.

**Checked, no issue:**
- Lemma 2.1(a)–(c), including the derivation of N₁ and both factorisations.
- Lemma 2.2, Lemma 4.1, Theorem 4.2, Corollary 4.3, Theorem 5.1 (q ≥ 3; the q = 2 values in Remark 5.2).
- Theorem 5.3 and the Jordan types; Proposition 6.1, Theorem 6.2, Corollary 6.3.
- Fixed-structure counts in Tables 1–3, and consistency of the ∗ entries with the theorems.
- The (C1) intersection pairs in §8.1–8.2.
- Proposition 8.3's Sylow deduction; Proposition 8.6 (fixed points of σ; the list of q ≤ 29 with (q²+1)/2 prime).
- Orbit counts 140/180 and line counts 2380/5220; the 10(q+1) residue model and the value 380 for q = 37.
- Proposition 9.1 (line count; unknown and equation counts 172/164, 352/340, 596/580; parity labels).
- N(H) order 28800/5760 and stabiliser orders 192/32/288.
- The hyperbolic-line lists of Proposition 8.1(d), which sum to 6642; the q = 13 lists, which are distinct and divisible by 17.
- Proposition 9.4 arithmetic (15/60/6; failures for m = 2 and for ε = 1 at m = 3); |PGSp(4,9)|.
- Lean declaration count (42), the `Frame.lean` composition (12 lemmas, 4 definitions), and the battery numbers against VERIFICATION.md.
- Correspondence of each Lean statement with its disclosed scope (prime order, arithmetic-only conclusions for 4.2(b),(c) and 5.3).
- The interpretation-gap paragraphs in §1.3, §13 and §15, which do not overclaim.
- The §14 overlap table against the gate verdicts.