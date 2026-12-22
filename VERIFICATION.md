# VERIFICATION — PaperMOvoidB

Pinned revision: `PAPER.md` sha256 66266025e84951b1e6bc5f0c03e760e63962bdaf08c75745b7076462ec727eb6 (`paper.pdf` sha256 08acea635838368bd89358b3a4d7f5d08452ddc6ac1ac7b9f33319735dbde7d3; revision r10, 2026-12-22, after the completed layer-8 pass and its Fable 5.2 delta review); Lean tree
commit `8082858424503f02081667120217604d9051f615` (first pin `fe38dea0a1cf08e6fb4c48cbe856b3b40675c29d`; later comment-only docstring commits `c6156bc` in `Regular.lean` and `8082858` in `Frame.lean`/`Congruence.lean`; `gate.sh` and `tests/tamper.sh` re-run at `8082858`, proof terms unchanged) (`MOvoidB/Frame.lean` 329 lines, `MOvoidB/Orbit.lean`
140, `MOvoidB/Congruence.lean` 363, `MOvoidB/Arrays.lean` 93, `MOvoidB/Regular.lean` 45, `MOvoidB/Bridge.lean`
57, `MOvoidB.lean`; 1,027 lines in the six module files, 42 theorem/lemma declarations); Lean 4.25.0 with
Mathlib v4.25.0.

## Lean (layers 1–9; `records/battery_fe38dea/`, battery run at the first pin `fe38dea`)

| check | result |
|---|---|
| `lake build MOvoidB` | exit 0, 3024 jobs, modules `MOvoidB`, `MOvoidB.Frame`, `MOvoidB.Orbit`, `MOvoidB.Congruence`, `MOvoidB.Arrays`, `MOvoidB.Regular`, `MOvoidB.Bridge` |
| `gate.sh` | PASS (33 declarations, standard axioms only); sweep of 183 `MOvoidB` constants, 0 nonstandard |
| axioms of the headline declarations | `propext`, `Classical.choice`, `Quot.sound` only; no `sorryAx` |
| `tests/tamper.sh` (six planted statement defects) | 6/6 rejected, tree restored |
| theorem statements audited | 42 theorem/lemma declarations (conclusion mutations and contradiction probes); the ablation harness selects the propositional binder hypotheses it recognises: 21 declarations, 84 jobs |
| conclusion mutations (layer 4) | 98 mutants: 97 rejected by error, 0 by heartbeat timeout, **1 SURVIVED** (`type4_nontrivial`, conclusion `False → True`: benign, the mutated conclusion is a tautology; the original conclusion is `False`), 0 unattributed; 7 statements generated no mutant and were inspected by hand (`inv_caseF_even`, `inv_mem_of_mem`, `mem_colPts`, `mem_linePts`, `mem_linesThrough`, `ss_C2_dvd`, `ss_C3_dvd`) |
| contradiction probe (layer 5) | no contradictions detected by the probes: 0 contradictory, 29 probed ok, 13 without hypotheses, 0 invalid, 0 timeout |
| hypothesis ablation (layer 6) | 84 jobs: 82 needed, 2 unused (`colSum_split` `_hN : 0 < N`, not needed; `type22_minus` `hp : 3 ≤ p`, implied by `2 ≤ m ≤ p−1`), 0 skipped, 0 timeout, bad controls 0 (a 6-thread copy of the same harness resumed the sequential pass after it stalled on the loaded host) |
| linter (layer 7) | 0 warnings in 7 files (library and scratch) |
| satisfiability (layer 8) | all 42 statements carry a result: the first pass (23:24 UTC) recorded `colSum_split` SAT-CERTIFIED and `array_row_total` unresolved (both carried over, not re-run); the completion pass (2026-12-22 01:27–02:04 UTC, same commit `fe38dea`, identical file SHA-256; logs `records/battery_fe38dea/layer8_completion_20261222.log`, `layer8_erase_fix_20261222.log`; note in `report.md`) searched the other 40. 12 SAT-CERTIFIED: `root_identity_zero`, `root_identity_one` by a deterministic witness (hypothesis-free: the certificate shows only that the binder types are inhabited); `colSum_split`, `inv_I1_arith`, `inv_I2_arith`, `root_group_conclusion`, `type4_congr`, `type22_minus`, `ss_S1_congr`, `ss_S3_congr`, `ss_C2_dvd`, `card_modEq_fixed` by a witness proposed by the local model and checked by Lean (the hypotheses are jointly satisfiable). 30 unresolved, 0 statement-invalid after one statement-builder repair: for `erase_card` the statement builder had missed the two auto-implicit binders `{m : ℕ}` `{O : Finset G.Pt}` (the completion pass recorded `stmt-invalid` in `layer8_completion_20261222.log`); with them added the statement elaborates and the search reports `unresolved` (`layer8_erase_fix_20261222.log`). Of the 30 unresolved, 26 carry a `G : Frame q` binder (no term of this type is constructed in the development; the generated statement of every `sat` record is its `stmt` field in `results.jsonl`, and `layer8_statements.tsv` tabulates the binder column) and four do not: `array_row_total`, `array_total_size`, `inv_mem_of_mem`, `type4_nontrivial` (conclusion `False`, and the theorem is proved, so its hypotheses are inconsistent). Unresolved is recorded as unresolved, not as a pass |
| bridge inventory (layer 9) | 9 notions, 1 flagged has-bridge, 8 flagged no-bridge by the heuristic (which does not see the explicit `Bridge.lean` bridges) |

**What the Lean development proves.** The structure `Frame` (`Frame.lean:29`) carries the incidence axioms
of a generalised quadrangle of order (q,q), the hyperbolic lines and the polarity as fields; no Lean
object instantiates W(3,q) and the formal theorems are stated for an abstract `Frame q`. `ovoid_size`
and `nP_eq` give |O| = m(q²+1) and Lemma 2.1(a), `hyp_sum` is Lemma 2.1(b); the geometric counts used
are among the structure fields. `card_modEq_fixed` (`Orbit.lean:42`) proves the orbit congruence for a
cyclic group of prime order; `fixed_line_ti`, `fixed_line_hyp` and `fixed_pair_congr` are Lemma 3.1 on a
fixed t.i. line and a fixed hyperbolic line and formula (1). `inv_caseF_even` is Theorem 4.2(a);
`inv_I1_arith` and `inv_I2_arith` are the arithmetic conclusions of Theorem 4.2(b),(c).
`root_identity_zero`, `root_identity_one` are the two polynomial identities of Theorem 5.1 and
`root_group_conclusion` its arithmetic conclusion. `type4_congr`, `type4_nontrivial` and `type22_minus`
are the arithmetic cores of Theorem 5.3. `ss_S1_congr`, `ss_S3_congr`, `ss_C1_congr`, `ss_C2_dvd`,
`ss_C3_dvd` are the congruence clauses of Theorem 6.2. `colSum_split`, `array_row_total`,
`array_total_size` are the counting consequences of the row equations of Proposition 9.1, and `klein_regular` is the count identity of Corollary 10.2 (no Klein quadric is constructed).
`Bridge.lean` supplies the layer-10 bridges.

**What is not proved in Lean.** No Lean instance of W(3,q) is constructed. The classifications of
elements of prime order (Lemma 4.1, Proposition 6.1), the passage from eigenspaces to fixed lines, the
line-structure arguments inside Theorems 4.2, 5.1, 5.3 and 6.2, and Lemma 2.1(c) are prose; the Lean
theorems are the congruences and the arithmetic conclusions listed above. The construction of the array
model of Proposition 9.1 and the array-to-ovoid equivalence are prose; Lean proves the counting
consequences of the row equations only. All numerical statements are reproduced computation or solver
output.

## Reproduced computations (records in `records/repro/`, `REPRO.md`, `NUMBERS.md`)

- Shared supplement: 397/397 entries of `SHA256SUMS` match; no file edited.
- The checks printed in the supplement README: `ext3/check_table.py` for Theorems 8.2 and 8.4 (the
  printed sets rebuilt from the matrices and Tables 4, 5: 2380 lines with 5 points, 5220 lines with 7
  points; equal to the json files); `ext4/check_arrays.py` (the six printed arrays: 54 orbits, 246
  points, 3-ovoid on all 820 lines, equal to the solution files).
- Further Paper B scripts: `ext2/verify_prime.py`, `ext3/verify_prime.py`, `ext3/verify.c` (both sets),
  `ext3/verify_six.py`, `ext4/c1model.py 3^2 c1_q9.txt` (172 variables, 164 line orbits), the three
  `classify9.py` enumerations and their second runs (the script's variant option: another representative of the case and another solver seed) — (A1) 0 solutions complete in 456 s and 602 s,
  (A2) 6 solutions complete in 978 s and 1148 s, (B) 0 solutions complete in 185 s and 225 s, with the
  six hyperbolic-line lists of Proposition 8.1(d) —, `classify9_check.py` (six solutions, nauty
  certificates of the six classes, stabiliser order 5), `transv_count.py 3 2` (m = 2 impossible; m = 3:
  15/60/6 lines and no solution for ε = 1; m = 8 none), `census9.py 1 600` (600 seeds: 598 runs ended with a verified 3-ovoid (2 runs without a solution within the time limit under load); all 598 have six points on ℓ₁ and none on ℓ₂; the six hyperbolic-line lists occurred 96, 91, 108, 109, 103, 91 times (the paper reports 97, 91, 109, 109, 103, 91 for its 600 seeds; the counts differ in two classes (by 1))), `verify.py`
  (Lemma 2.1 identities on the small examples; the two factorisations of Theorem 5.1 `eps=0:
  m*q*(-m*q+3*m+q^2-2*q-1)`, `eps=1: q*(-m+q+1)*(m*q-3*m+2)`), `f2.py 3 5 7`, `satcheck.py 7 3 S1,Irr 2`
  and `7 5 S1,Irr 2` (both cells UNSAT for CaDiCaL). Logs and their SHA-256:
  `records/repro/LOG_SHA256SUMS.txt`.
- Independent re-implementation `checks/independent_check.py` (own code; parses the matrices g, Tables 4,
  5 and the six arrays of Table 7 from the supplement's `paper/paperB.tex`, builds W(3,q) from the
  alternating form and GF(81) = GF(3)[X]/(X⁴+X+2) with its own arithmetic): the 5-ovoid of W(3,13)
  (850 points, 2380 lines all meeting it in 5, 140 orbits of ⟨g⟩ of length 17, g¹⁷ = −I) and the 7-ovoid
  of W(3,17) (2030 points, 5220 lines all 7, 180 orbits of length 29, g²⁹ = I); the six arrays: row
  equations and all 720 pair equations hold, 20 row + 144 distinct pair equations = 164 distinct
  equations of rank 91 (over ℚ and modulo a large prime; `checks/rank_q.py`), 246 points each, hyperbolic-line distributions equal to the six printed lists.
  It also builds W(3,9) in the model E ⊕ E from the definitions (820 points, 820 t.i. lines, 6642 hyperbolic lines computed as polar intersections) and finds the six hyperbolic-line distributions (351,815,1330,1650), (321,885,1320,1590), (291,935,1390,1410), (306,935,1255,1650), (331,865,1310,1630), (361,755,1480,1450), equal to the six printed lists. Log: `checks/independent_check.log`; final line INDEPENDENT CHECK OK. In the same run g has projective order 17 with g¹⁷ = −I at q = 13 and order 29 with g²⁹ = I at q = 17.
- No re-run contradicted its claim. Two census runs ended without a solution within the time limit (598 of 600 succeeded; frequencies 96, 91, 108, 109, 103, 91 against the paper's 97, 91, 109, 109, 103, 91 — the two experiments are reported separately in `REPRO.md`); this does not bear on Theorem 9.2. `checks/check_paper_tables.py` confirms that the printed data of Tables 4, 5 and 7 in `PAPER.md` are identical to the data of the supplement's `paperB.tex` (log `checks/check_paper_tables.log`).

## Layers 10–15

- Layer 10: `Bridge.lean`, seven bridge lemmas; gate REQUIRED 33 declarations.
- Layer 11: `check_paper_format.py --lean-tree lean` anchors 28/28 resolve to declaration lines;
  `namecheck.py` reports 0 unknown backticked names.
- Layer 12: `REVIEW_TRIAGE.md`; independent full-remit reviews of the frozen revisions (Astra 6.2 on r1–r5,
  Opus 5.5 on r2–r4, Argon on r2, Fable 5.2 on r5), with the two-inventory check; all findings
  dispositioned there; changed text re-reviewed; the dispositions and rounds are recorded in
  `REVIEW_TRIAGE.md`.
- Layer 13: `LAYER13_BLIND.md`; blind writer gemini-4-argon on a 1,095-word extract, 16 statements
  `blind_1`–`blind_16`, type-checked on the compute host (16 sorry warnings, 0 errors); pairing and
  comparison by inspection. The writer had previously produced the r2 review of the paper, which describes
  the formalised statements in prose in Section 1.2; the extract contains neither the Lean sources nor
  any review text.

## Interpretation gap

Kernel acceptance and axiom reports (build and gate) check the proof terms; layers 4–7 are diagnostic
tests of the stated results and proofs (a heartbeat timeout is inconclusive, not a rejection; the linter
is not a proof), layer 8 is a witness search (its completed pass returns 12 SAT-CERTIFIED of 42 — joint satisfiability of the hypotheses for 10, inhabited binder types for the 2 hypothesis-free statements — and 30 unresolved, 26 of them with a `G : Frame q` binder), and none of
layers 1–8 shows that the formal statements mean what the prose says; layers 9–13 narrow this gap
without closing it. The Lean forms of the collineation theorems are the congruences and arithmetic
conclusions stated in `STATEMENT_SHEET.md`; the group-theoretic deductions are prose.

## Layers 14 and 15 (2026-12-22)

Run on the final r10 text (`PAPER.md` sha256 `66266025…`, 33 pp). `LAYER14.md` is the restatement
audit: every numbered statement (Theorems 1.1(a)–(c), 1.2(a)–(c), 1.3(a),(b), 1.4(a),(b), 5.1, 5.3,
6.2, 8.2, 8.4, 9.2; Corollaries 4.3, 5.4, 6.3, 9.3, 10.1, 10.2; Lemmas 2.1(a)–(c), 2.2, 3.1, 4.1;
Proposition 6.1; Remarks 4.4, 5.2, 5.5; Proposition 8.1, 8.3, 8.5, 8.6, 9.1, 9.4, 9.5; Tables 1–7)
against its Lean declaration, prose proof, cited source or reproduced computation, with the arithmetic
recomputed (cardinalities 246/850/2030, orbit counts 50·17, 70·29, line counts 2380/5220/820, Lemma
2.1(c)'s two identities, Theorem 5.1's polynomial differences, Theorem 5.3/6.2 arithmetic,
Proposition 8.1(d)'s hyperbolic-line list 6642 lines / 19926 incidences, Proposition 9.4's 15+60+6
lines, Proposition 9.5's 600/598 frequency sums). `LAYER15_CLAIMS.md` is the claim-by-claim table from
`GATE.md` (REFRAME; 43 rows; `EXISTS-FULL`: C7 [3]/[4], C8 [4, Thm 4.3], C10 Payne–Thas [11];
`EXISTS-PARTIAL`: C12, C21, C30, C37, C38, C42, C43; the rest `NONE-FOUND`; no priority claim for
Theorems 4.2–6.2, [6] not read). No mathematical finding; the Lean tree and the paper text are unchanged
(the frozen §13 names layers 10–13; adding 14–15 there would be a text edit and a PDF rebuild).
