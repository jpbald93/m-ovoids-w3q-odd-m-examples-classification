**Verdict: minor revision** — r8 closes E8 (paper side), E13, E22, E25 and E26 and largely E24, and no edited sentence is mathematically wrong, but the E24 sentence is muddled, one added title should be checked, and E1, E3, E4, E17 and the E18 remainder are unchanged.

**G1 — E1. -> not addressed**: No change for Theorem 9.2; left to the author as agreed.

**G2 — E2. -> addressed**: Unchanged.

**G3 — E3. -> partly**: Unchanged ([4], [6] still unread). The abstract's new "to our knowledge" is an appropriate hedge.

**G4 — E4. -> partly**: No change; still no retrievable identifier for [2].

**G5 — E5. -> addressed**: Unchanged. The correction of the Proposition 8.3 Sylow-3 element to diag(ω, ω⁻¹, ω, ω⁻¹) is right, assuming §8.2 uses the same form as §8.1 (B = x₀y₁ − x₁y₀ + x₂y₃ − x₃y₂). Its eigenspaces ⟨e₀, e₂⟩ and ⟨e₁, e₃⟩ are skew t.i. lines, whereas the r7 matrix was not symplectic for this form.

**G6 — E6. -> addressed**: Unchanged.

**G7 — E7. -> addressed**: "not used in the source proofs" is accurate and drops the questionable appeal to convention.

**G8 — E8. -> partly**: §15 now reads "for a single permutation of prime order (Lemma 3.1)", which agrees with §3. No change to the `Orbit.lean` docstring is reported. In §3, "the rank-two subgroup {1 + aN}" is ambiguous between rank of N and rank of the group; I could not check it against Remark 5.5, which is not in the diff.

**G9 — E9. -> addressed**: Unchanged.

**G10 — E10. -> addressed**: Unchanged. The new `IsDualRegularSystem` wording ("generic predicate … no dual frame or transport theorem … Corollary 10.1 is prose") is a correct narrowing and matches the reported statement-sheet row.

**G11 — E11. -> addressed**: Unchanged.

**G12 — E12. -> addressed**: Unchanged.

**G13 — E13. -> addressed**: The duplicate sentence is deleted. The proof of Theorem 9.2 now gives only the timings of the author's second runs, not their outcome; add "with the same results (six solutions in the six classes for (A2))" to the timing sentence.

**G14 — E14. -> addressed**: Unchanged.

**G15 — E15. -> addressed**: Unchanged. "Not supplied by that corollary" (§10) and the matching overlap-table cell are more careful than the r7 wording and consistent with each other.

**G16 — E16. -> partly**: Titles are added for the three arXiv items, but they are still not in the reference list or the overlap table. I could not verify the titles. The one given for arXiv:2406.03043 does not match my recollection of that paper ("Ramsey numbers and extremal structures in polar spaces"), so check all three against the arXiv records.

**G17 — E17. -> not addressed**: Unchanged; left to the author.

**G18 — E18. -> partly**: Nothing in the diff touches "The following paragraph is the draft's account" (§12), the header line, the N and H symbol clashes or the carets. The abstract's "computer-found" is fine.

**G19 — E19. -> no action required**: The new mathematical edits are covered in G5, G24 and G26.

**G20 — E20. -> no action required**: No number changed. "In the earlier runs" in Proposition 8.1 and §8.1 is a consistent clarification.

**G21 — E21. -> no action required**: The pin is unchanged. The §1.3 relabelling is consistent with the §13 status table: the numerical contents are described as "labelled in Section 13", and Corollary 9.3 as a deduction from Theorem 9.2.

**G22 — E22. -> addressed**: §13 now says r2 "describes the statements in prose in Section 1.2", and VERIFICATION.md and LAYER13_BLIND.md are reported to say the same.

**G23 — E23. -> addressed**: Unchanged.

**G24 — E24. -> addressed, wording issue**: The conclusion and the new d = 3 argument are correct. If d = 3, then q has odd order mod r, so −1 ∉ ⟨q⟩, the inverse orbit is distinct, and there would be six eigenvalues. But the sentence first asserts "d divides 4 (λ ∈ GF(q⁴)), so d ∈ {1, 2, 4}" and then excludes d = 3, which is self-inconsistent. The parenthesis is also unjustified as written. Either say "d ≤ 4" and keep the d = 3 exclusion, or justify λ ∈ GF(q⁴) by r | q⁴−1 (from r dividing the group order with r ≠ p) and drop the d = 3 clause.

**G25 — E25. -> addressed**: The label, the body and the status row all now say that the order-15 exclusion rests on Theorem 9.2 (solver output) and on the nauty stabiliser orders.

**G26 — E26. -> addressed**: The reason is now in the body and is correct. The step from "an element of order 41" to "the cyclic group of Proposition 8.6" is left implicit; it holds because 41 divides |PGSp(4,9)| exactly once, and a half-clause would close it.

**G27 — Corollary 9.3 parenthesis. -> no issue**: "a semilinear collineation with non-trivial field-automorphism part" is a correct replacement for the loose r7 wording.