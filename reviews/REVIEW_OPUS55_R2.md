**Verdict: minor revision.** The mathematics I could check is sound. Several status labels contradict the Section 13 status table, one open problem states the wrong congruence condition, and some battery and Lean-description claims are not supported by the sources.

1. **F1 (major) — Remark 4.4, Remark 5.2, Remark 5.5, Tables 1–3 captions, Proposition 8.1(d), Propositions 8.3, 8.5: labels.**
   - **What is wrong.** These items carry the label "*reproduced computation*":
     - Tables 1–3 captions;
     - Remark 4.4 ("reproduced computation, Table 2");
     - Remark 5.5 ("existence clause is reproduced computation");
     - Proposition 8.1(d) ("reproduced computation and nauty");
     - Proposition 8.3 ("reproduced computation by verify.c and nauty");
     - Proposition 8.5.
     The Section 13 status table and VERIFICATION.md say the opposite: Tables 1–3 and Propositions 8.1(a)–(c), 8.3 and 8.5 are "solver output … not re-run here", and the nauty stabiliser runs (`stab.py`, census13_stab.log) were not re-run.
     - Remark 5.2's 5-ovoid of W(3,9) invariant under a transvection appears in no re-run list.
   - **Why it matters.** Section 13 defines "reproduced computation" as re-run here and reproduced. These labels therefore claim more than the record supports.
   - **Fix.** Relabel these as "solver output / author's computation (supplement; not re-run)". Keep "reproduced" only for the items actually re-run:
     - the q = 9 sets, via Table 7 and Theorem 9.2;
     - the thirteen W(3,13) sets, if verify.c was in fact re-run on them;
     - the m = 3 CaDiCaL cells.

2. **F2 (major) — §11, Open problem 1.**
   - **What is wrong.** "For q ≡ −1 (mod 5), is there one that is a union of cyclotomic classes of order 10(q+1)…, as for q = 13, 17" uses the wrong condition. Section 8.4 correctly requires q² ≡ −1 (mod 5), i.e. q ≡ ±2 (mod 5).
     - Here 13 ≡ 3 and 17 ≡ 2 (mod 5).
     - q ≡ −1 (mod 5), e.g. q = 29, gives q² ≡ 1 (mod 5), so no index-5 subgroup of C exists.
   - **Why it matters.** As stated, the question concerns a construction that does not exist.
   - **Fix.** Replace "q ≡ −1 (mod 5)" with "q² ≡ −1 (mod 5)".

3. **F3 (minor) — Corollary 5.4 label vs §13.**
   - **What is wrong.** The label reads "Lean: `ss_C2_dvd` for r | 2m ⇒ r | m". Section 13 says `ss_C2_dvd` is "not for Corollary 5.4, which follows from Theorem 5.3 and Cauchy's theorem". The corollary is about p, not about a cancellation r | 2m.
   - **Fix.** Drop `ss_C2_dvd` from the label: "Theorem 5.3 + Cauchy; prose".

4. **F4 (minor) — Theorem 1.2(a), status table: "(a) Lean".**
   - **What is wrong.** `inv_caseF_even` takes the stable t.i. line as a hypothesis. Section 13 itself says "the existence of the stable line is prose" (it is Lemma 4.1).
   - **Fix.** Label (a) like (b) and (c): "conclusion Lean, existence of the fixed t.i. line prose (Lemma 4.1)".

5. **F5 (minor) — Corollary 10.2, status "Lean (`klein_regular`)".**
   - **What is wrong.** `regCount` is defined so that the t.i. case is `card + card` and the hyperbolic case is exactly the left-hand side of `hyp_sum`. The theorem is therefore `hyp_sum` plus a tautology, and no generators or quadric appear.
   - **Why it matters.** Section 13 discloses this ("no Klein quadric is constructed"), but the plain "Lean" status overstates what is proved.
   - **Fix.** Use the status "count identity Lean (`klein_regular` = `hyp_sum`); Klein correspondence prose".

6. **F6 (minor) — §13 / VERIFICATION, layer 6 ablation: "2 unused".**
   - **What is wrong.** The sources contain at least three further visibly unused hypotheses, each marked with a leading underscore:
     - `inv_I1_arith` `_hq : Odd q`;
     - `fixed_line_hyp` `_hO : G.IsMOvoid m O`;
     - `ss_S3_congr` `_h22`.
     The `[Fact r.Prime]` in `ss_S1_congr`/`ss_S3_congr` also appears unused.
   - **Why it matters.** The reported ablation count is inconsistent with the code.
   - **Fix.** Explain why these were not reported (e.g. excluded by name), or correct the count. Drop or justify the unused hypotheses.

7. **F7 (minor) — §13: "`Frame.lean` (329 lines, one structure, 13 definitions and lemmas)".**
   - **What is wrong.** The file has 4 definitions (`linePts`, `linesThrough`, `colPts`, `IsMOvoid`) and 12 lemmas/theorems. Its module docstring also advertises `orbit_congruence`, which does not exist in it.
   - **Fix.** Correct the count to 16 and remove the stale docstring item.

8. **F8 (minor) — §1.2 and §3: "which is the case of all applications (d = 2, p, r)".**
   - **What is wrong.** Lemma 3.1 is also applied with non-prime or non-listed orders:
     - Remark 5.5: the group {1 + aN} of order q = p^h;
     - Section 8.5 and the (C1) model: H of order (q+1)/2 = 9 for q = 17;
     - Proposition 9.4: the transvection of order 3 in W(3,9).
   - **Fix.** Restrict the sentence to Theorems 4.2, 5.3 and 6.2, and state that the other uses rely on the prose lemma.

9. **F9 (minor) — Remark 5.2: "For q even a single transvection is an involution and does not generate E(C)".**
   - **What is wrong.** This is false for q = 2, where |E(C)| = 2.
   - **Fix.** Write "for q even, q ≥ 4".

10. **F10 (minor) — Corollary 9.3 / Proposition 8.1(c).**
    - **What is wrong.** The proof excludes all rank-2 elements of order 3 using one representative for the anisotropic form and one for the isotropic form. Section 7's "single conjugacy class of subgroups" justification is stated only for q = 3, 5, 7.
    - **Why it matters.** Without it, the exclusion behind Corollary 9.3 rests on an unproved choice of representatives.
    - **Fix.** Justify that over GF(9) each of the two kinds is a single PGSp(4,9)-class of subgroups (e.g. via β up to similitude), or weaken the corollary.

11. **F11 (minor) — Proposition 9.5 label: "reproduced computation: 600 seeds re-run".**
    - **What is wrong.** The re-run gave 598 successes and different frequencies (96, 91, 108, 109, 103, 91), while the statement asserts "Every run ended with a 3-ovoid".
    - **Fix.** Label it "random experiment; re-run qualitatively consistent (598/600)", or report both runs in the statement.

12. **F12 (minor) — Proposition 8.3(a): "Among 14 further solutions … eight pairwise inequivalent ones".**
    - **What is wrong.** It is unclear whether the Table 4 set is among the eight or the thirteen, so "at least thirteen" (also used in Theorem 1.1) is ambiguous.
    - **Fix.** State explicitly which class the Theorem 8.2 set belongs to.

13. **F13 (minor) — §12 Literature vs §14 coverage limits.**
    - **What is wrong.** Section 12 makes content claims about sources whose full texts were not opened:
      - [4]: "In [4] we found the question…, the remark that the situation for odd m is unclear, and no statement about involutions";
      - [3]: "In [3] it is reported that…".
      Section 14 says both were "metadata only" and that the question and Theorem 4.3 are "quoted from the draft". The overlap table likewise asserts the content of [6] ("existence … cited"), which was never read.
    - **Why it matters.** The negative prior-art statements ("no statement about involutions") are unsupported for [4] and [6], and Theorems 4.2(b) and 5.3 concern exactly m = (q+1)/2, the case treated in [6].
    - **Fix.** Mark these as relayed from the draft and unverified, and soften the "not found" claims accordingly.

14. **F14 (informational) — Table 6.**
    - The header row has 4 columns but the separator `|---|---|---|` has 3, so the table is malformed.
    - Fix the separator.

15. **F15 (informational) — Abstract.**
    - At roughly 330 words it is long for an abstract.
    - It contains no citations. Content agrees with the body.

**Checks with no issue:**
- Checked Lemma 2.1, Lemma 2.2, Lemma 4.1 and Theorem 4.2. This includes the Theorem 5.1 counting (N₁ = m(q−1)+ε and both factorisations, against the Lean `ring` proofs).
- Checked Theorem 5.3, Proposition 6.1 and Theorem 6.2 against `type4_*`, `type22_minus` and `ss_*`.
- Checked the fixed-point and line counts in Tables 1–3 and the ∗ entries.
- Checked the order-5 (q = 9) and order-7 (q = 13) intersection pairs.
- Checked Proposition 8.6: the fixed points of σ and the primality list for q ≤ 29.
- Checked the cyclic-model residues: 2(q+1), 10(q+1), |D| = 10m.
- Checked the Proposition 9.1 counts (172 unknowns, 164 equations, q(q²−1) lines).
- Checked the Theorem 9.2 numbers:
  - |N(H)| = 28800 and 5760;
  - the 30/180 four-subset orbits;
  - |S| = 192, 32, 288;
  - 6 × 5760 = 34560.
- Checked the six hyperbolic-line lists (each sums to 6642).
- Checked the Proposition 9.4 case analysis (15/60/6; m = 2 excluded).
- Checked |PGSp(4,9)| and |PΓSp(4,9)| = 6886425600.
- Checked the line and point totals in Theorems 8.2 and 8.4.
- Checked that every cross-reference resolves.
- Checked the 42-declaration count and the 1,027 lines.
- Checked §1.3 and §13 on the interpretation gap; they are plainly stated.