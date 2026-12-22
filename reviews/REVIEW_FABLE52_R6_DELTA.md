**Verdict: minor revision** — r6 fixes most of the labelling findings correctly, but F1 and F17 are untouched, F3, F4, F7, F16 and F18 are only disclosed or half-done, and the edits introduce a few new inconsistencies (D5, D13, D22).

**D1 — F1: completeness of Theorem 9.2 rests on one uncertified CP-SAT pipeline. -> not addressed**: No DRAT certificate, blocking-clause check or second implementation was added. The title ("a classification for q = 9") and the abstract ("We show by a complete computer enumeration … exactly six") are unchanged and carry no "uncertified" qualifier.

**D2 — F2: unhedged priority claims. -> addressed**: The abstract now reads "the first … known to us", which is correct. The title's "new examples" is unchanged but is covered by §14.

**D3 — F3: pinpoint citations to unread sources; comparison with [6]. -> partly**: §12 and §14 now say the pinpoints to [4] and [6] are relayed and unchecked, which is accurate. The sources were still not read, the pinpoints remain in §1 and Table 6, and the comparison of the m = (q+1)/2 statements with [6] was not done.

**D4 — F4: dependence on the unlocatable draft [2]. -> partly**: The status key and the Corollary 10.1 label now say "unpublished companion draft", which is correct. No retrievable identifier for [2] is given.

**D5 — F5: exclusions that follow from Theorem 6.2 were labelled solver output. -> addressed, with a NEW ISSUE**: The added arguments for order 25, order 49 and order 21 at m = 5 are correct, as is "no element of order 3 stabilises a 5-ovoid of W(3,13)". But the new closing sentence of Proposition 8.3, "For m = 3 the exclusions remain solver output", contradicts the sentence two lines earlier that the order-49 exclusion at m = 3 follows from (C2); it should name only orders 17 and 21. "Two of the exclusions" also covers three (order 49 at m = 3 and m = 5, order 21 at m = 5), and the argument now sits inside the proposition statement rather than after it.

**D6 — F6: "(For m = 5 such elements do occur)". -> addressed, one check needed**: The new parenthesis is mathematically correct. However, §12 now labels the calibration class "one class of order 3 (β anisotropic)", and that identification was my inference, not a record. The order-3 class in the log could be the transvection class (Proposition 9.4 reports a transvection-invariant 5-ovoid), so confirm against the log or drop the label.

**D7 — F7: ablation row. -> partly**: "21 of the 42 declarations" is added, and the false general rule is replaced by a factual statement about three hypotheses. The row still does not say that `_hO`, `_hq` and `_h22` are unused (so "q odd" is unused in `inv_I1_arith`), and does not explain why `_hN` was tested when the other underscore names were not.

**D8 — F8: §1.2 versus §3 on Lemma 3.1. -> addressed**: §1.2, §3 and the status row now agree, and the transvection is correctly placed in the prime case. Two residues remain: "groups of composite order" is loose, since H has prime order 5 and 7 for q = 9 and 13 (the real distinction is group versus single permutation). The `Orbit.lean` docstring at the unchanged pin still says "the form in which the paper uses the lemma".

**D9 — F9: labels of Corollaries 4.3, 5.4, 6.3. -> addressed**: The labels now read "prose, from the partially formalised Theorem …" and match the status table.

**D10 — F10: labels of Theorems 1.4 and 6.2. -> addressed**: Both labels and the status row now separate (C1), (C3) in the frame, (S1), (S3) from assumed congruences, (C2) cancellation only, and (S2) prose. This matches the Lean statements.

**D11 — F11: status rows for Corollary 9.3 and Theorem 1.1(a). -> addressed**: Both rows are corrected as requested.

**D12 — F12: statement sheet pin; layers 4–9 commit. -> addressed**: The sheet is re-issued at `8082858` with the `fe38dea` note, and the layer 4–9 rows carry "(run at `fe38dea`)". This is consistent with VERIFICATION.md.

**D13 — F13: "No re-run failed to reproduce"; "two seeds each". -> partly, with a NEW ISSUE**: The reproduction sentence is fixed and its arithmetic is right (598 of 600; two classes differ by 1). But the Theorem 9.2 status row now says "a second run each (another representative and seed)" for the replay, which is more specific than before. VERIFICATION.md and §13 still record only "a second run each", so the parenthesis is unsupported unless the replay log shows it.

**D14 — F14: timings. -> addressed**: "about half an hour" fits 1443 s, 1619 s and 1975 s.

**D15 — F15: §12 versus §10 on [7]. -> addressed**: The contradiction is resolved. "Self-contained" should be read as "independent of [7]", since Corollary 10.1 still rests on [2] and Theorems 8.2 and 8.4; a word to that effect would avoid an overclaim.

**D16 — F16: §14 completeness. -> partly**: [8] and [9] now have page and article numbers, and the three arXiv items get a one-word description. They still have no author or title, are not in the references or the overlap table, and the new sentence repeats the "full texts read" list just before it. The modular-equality item (arXiv:2111.07350) is dismissed without saying whether it was read, and the Cameron–Liebler modular equality is not mentioned. The [6] row now says "the draft says [6] was not read either", which is still awkward. The opening "Searches were run on 2026-12-21" now sits beside a query re-run on 2026-12-22.

**D17 — F17: availability. -> not addressed**: "no public repository or DOI is assigned yet" is unchanged.

**D18 — F18: presentation and process residue. -> partly**:
- Fixed: "Section 14 says"; "Theorem 5.1 and Proposition 9.4"; the "Sections 8.1–8.2" heading; the garbled 12-minute sentence; "the array searches"; a → b in Proposition 9.4 (all occurrences consistent); search reports moved out of the proof; "now proved by hand"; "no longer uses".
- Not fixed: the header line with version token and layer jargon; "The following paragraph is the draft's account"; the N and H symbol clashes; the §1 roadmap; the TeX-style carets.
- Worse: the abstract caveat reads "prime order 5 (re-checked), 17, 29 (not re-run)", which is process jargon a reader cannot interpret; say "(the orders 17 and 29 computed with nauty)" or similar.
- Worse: "In the parallel-tempering runs the local search with restarts was replaced by parallel tempering" is circular.

**D19 — F19 (informational): mathematics checked. -> no action required**: The only mathematical edits are those in D5 and D6 and the a → b renaming; they are correct apart from the points noted there.

**D20 — F20 (informational): numbers checked. -> no action required**: No table or number changed except the timing and census wording (D13, D14).

**D21 — F21 (informational): Lean, reproduction, limits. -> no action required**: The Lean pin is unchanged; the label edits (D8–D10) now agree with the statements.

**D22 — Layer 12 reviewer list versus Layer 13 blindness. -> NEW ISSUE**: The new Layer 12 sentence says "Argon on r2" reviewed the paper. Layer 13 says the blind re-formalisation was by "a model that wrote neither the Lean nor the reviews", and VERIFICATION.md names the blind writer as gemini-4-argon. If these are the same model, the Layer 13 sentence is false and the blindness claim is weakened; clarify or correct.

**D23 — Reviewer and model names in the scientific text. -> NEW ISSUE**: The Layer 12 sentence in §13 now lists reviewer model names and revision ranges (r1–r5 and so on). This adds process residue of the kind F18 asked to remove; keep it in `REVIEW_TRIAGE.md` and VERIFICATION.md only.