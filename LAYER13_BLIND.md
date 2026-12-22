# LAYER 13 — blind re-formalisation (writer: gemini-4-argon)

The writer read only `layer13/blind_extract.txt` (a 1,095-word prose extract of the
formalised core, written from the Lean definitions without any Lean identifier, paper
citation or code), and produced a single Lean file restating the items as `blind_1` …
`blind_16` with `:= by sorry` (`layer13/BLIND_RESTATEMENT_ARGON.raw.md`, 9,148 chars, 60 s,
started and finished 2026-12-22; timings in `layer13/argon_times.txt`). The code block was
extracted to `records/PaperMOvoidBBlind.lean` (208 lines) and type-checked on the compute
host: 16 `declaration uses 'sorry'` warnings, 0 errors.

Note: the writer had previously produced a full review of an earlier revision of the paper
(the r2 review, whose Section 1.2 describes the formalised statements in prose); the extract
given to it contains neither the Lean sources nor the review text.

## Pairing (by inspection)

| blind | Lean declaration | comparison |
|---|---|---|
| blind_1 | `ovoid_size` | same statement (a `GQFrame` with the same axioms as fields; a `Finset` of `F.Pt`) |
| blind_2 | `nP_eq` | same; `F.chi` is the indicator `if P ∈ O then 1 else 0`, collinearity via `F.col` |
| blind_3 | `hyp_sum` | same |
| blind_4 | `card_modEq_fixed` | same content; `Nat.Prime p` as an explicit argument (not a `Fact` instance), invariance as `A.map sigma.toEmbedding ⊆ A` (equivalent to pointwise) |
| blind_5 | `fixed_line_ti`, `fixed_line_hyp`, `fixed_pair_congr` | conjointly the t.i. and hyperbolic fixed-line congruences and (1); invariance of `O` and of the lines as image equalities; equivalent |
| blind_6 | `inv_caseF_even` | same; `Even m` |
| blind_7 | `inv_I1_arith` | same; `Even m`/`Odd m` instead of `m % 2 = 0/1`; `Odd q` as a hypothesis (unused in the Lean proof as well) |
| blind_8 | `inv_I2_arith` | same |
| blind_9 | `root_identity_zero`, `root_identity_one`, `root_group_conclusion` | one theorem with `let` bindings, the two identities as implications of `eps = 0`, `eps = 1` and the conclusion; same content |
| blind_10 | `type4_congr`, `type4_nontrivial` | conjunction of the two statements; same |
| blind_11 | `type22_minus` | same up to the order of hypotheses |
| blind_12 | `ss_S1_congr`, `ss_S3_congr` | conjunction; the S1 part quantifies a point `x0 : X` (so requires X nonempty), as the Lean statement takes `x0` explicitly; same |
| blind_13 | `ss_C2_dvd` | same |
| blind_14 | `array_row_total` | same (own `colSum` definition with the same meaning) |
| blind_15 | `array_total_size` | same; the blind statement adds the redundant hypothesis `2 ≤ q` |
| blind_16 | `klein_regular` | split into `regCountLine` (twice the intersection with a t.i. line) and `regCountHyp`; same |

## Recorded differences

* The blind writer split the composite paragraphs into conjunctions (blind_5, blind_9,
  blind_12, blind_16) and defined its own `colSum`; these are presentational.
* Our `Arrays` development does not include the row-count corollary for q = 9 (an earlier
  attempt to state it hit a whnf timeout; it was dropped from the Lean tree and the
  sentence after Table 7 is prose). The blind extract did not ask for it.
* The blind structure has the same fields as `Frame` (including `col_symm`, which `Frame`
  derives from `col_iff` rather than asserting). No unconstrained rank fields: the
  extract stated the axioms, and the writer took them as fields.

Compared by inspection of the statements; the blind file is not proved (all `sorry`) and is
not part of the pinned tree. It shows that a reader working only from the extract arrives at
statements with the same hypotheses and conclusions.
