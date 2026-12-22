# leancheck — movoidb_lean (2026-12-21 23:24 UTC; layers 4–9 complete 2026-12-22 02:04 UTC)

- path: $HOME/movoidb_lean (layer-8 completion pass in worktree $HOME/movoidb_lean_l8 at the same commit, identical file SHA-256)
- HEAD: fe38dea0a1cf08e6fb4c48cbe856b3b40675c29d
- uncommitted entries: 0

## Layers 1-2 — gate and tamper
```
PASS (33 declarations, standard axioms only)
ok nP_eq_conclusion rejected
ok hyp_sum_conclusion rejected
ok orbit_congruence rejected
ok root_group_conclusion rejected
ok inv_I2_conclusion rejected
ok type22_minus_conclusion rejected
ALL 6 TAMPERING TESTS REJECTED
```
## Layers 4,5,8 — mutations, contradiction probe, satisfiability
# Lean statement audit (compute host)

Generated 2026-12-22 02:04 UTC

## TOTAL (per repo, duplicates counted in each repo)
{"thm": 42, "mut": 98, "killed": 97, "surv": 1, "tout": 0, "contra": 0, "sat": 12, "unres": 30, "nohyp": 0, "invalid": 0}

Baseline failures (files skipped): 0

## movoidb_lean
- theorems: 42
- step 1 mutants: 98 | killed 97 | killed-timeout 0 | SURVIVED 1 | unattributed 0
- step 2a contradiction probe: CONTRADICTORY 0 | ok 29 | no-hyp 13 | invalid 0 | timeout 0
- step 2b satisfiable: CERTIFIED 12 | unresolved 30 | stmt-invalid 0 | llm-error 0
- step 2b+ satisfiable by linked hand-written witness (separate from CERTIFIED): 0 [0 of them not certified by step 2b] | rejected claims 0
  - SURVIVED detail: 
  - SURVIVOR `type4_nontrivial` [False->True@1]: `False` -> `True`
  - needs manual satisfiability check: `array_row_total` (unresolved)
  - needs manual satisfiability check: `bridge_IsMOvoid` (unresolved)
  - needs manual satisfiability check: `bridge_linePts` (unresolved)
  - needs manual satisfiability check: `array_total_size` (unresolved)
  - needs manual satisfiability check: `bridge_colPts` (unresolved)
  - needs manual satisfiability check: `bridge_nP_eq` (unresolved)
  - needs manual satisfiability check: `bridge_hyp_sum` (unresolved)
  - needs manual satisfiability check: `bridge_fixed_line_ti` (unresolved)
  - needs manual satisfiability check: `bridge_regCount` (unresolved)
  - needs manual satisfiability check: `fixed_line_ti` (unresolved)
  - needs manual satisfiability check: `fixed_line_hyp` (unresolved)
  - needs manual satisfiability check: `fixed_pair_congr` (unresolved)
  - needs manual satisfiability check: `inv_caseF_even` (unresolved)
  - needs manual satisfiability check: `type4_nontrivial` (unresolved)
  - needs manual satisfiability check: `ss_C1_congr` (unresolved)
  - needs manual satisfiability check: `ss_C3_dvd` (unresolved)
  - needs manual satisfiability check: `mem_linePts` (unresolved)
  - needs manual satisfiability check: `mem_linesThrough` (unresolved)
  - needs manual satisfiability check: `mem_colPts` (unresolved)
  - needs manual satisfiability check: `mem_erase_inter` (unresolved)
  - needs manual satisfiability check: `linePts_card` (unresolved)
  - needs manual satisfiability check: `linesThrough_card` (unresolved)
  - needs manual satisfiability check: `sum_lines_card_eq` (unresolved)
  - needs manual satisfiability check: `ovoid_size` (unresolved)
  - needs manual satisfiability check: `colPts_eq_union` (unresolved)
  - needs manual satisfiability check: `nP_eq` (unresolved)
  - needs manual satisfiability check: `hyp_sum` (unresolved)
  - needs manual satisfiability check: `inv_mem_of_mem` (unresolved)
  - needs manual satisfiability check: `klein_regular` (unresolved)
  - needs manual satisfiability check: `erase_card` (unresolved)
  - no mutants generated (manual look): inv_caseF_even, inv_mem_of_mem, mem_colPts, mem_linePts, mem_linesThrough, ss_C2_dvd, ss_C3_dvd

## Layers 6,9 — hypothesis ablation and bridge inventory

(note: the sequential gap-check pass was stopped after it stalled on the loaded host (60 results);
`gapcheck_par.py`, the same harness with a 6-thread pool, resumed from its results file and
completed: `gap_results.jsonl`, `gap_report.md`, `gap_inventory.md`, `gapcheck_par.log`)

# gap checks (ablation + bridge inventory)

## hypothesis ablation
jobs 84 | UNUSED 2 | NEEDED 82 | SKIP 0 | timeout 0 | bad-control decls 0

- UNUSED `colSum_split` : `(_hN : 0 < N)`
- UNUSED `type22_minus` : `(hp : 3 ≤ p)`

see inventory.md for the definition table

# definition-bridge inventory (heuristic)

| repo | notion | file | flag | candidate bridge lemmas |
|---|---|---|---|---|
| movoidb_lean | `colSum` | a9d70f92 | NO-BRIDGE |  |
| movoidb_lean | `RowEq` | a9d70f92 | NO-BRIDGE |  |
| movoidb_lean | `Frame` | 2b864541 | NO-BRIDGE |  |
| movoidb_lean | `linePts` | 2b864541 | NO-BRIDGE |  |
| movoidb_lean | `linesThrough` | 2b864541 | NO-BRIDGE |  |
| movoidb_lean | `colPts` | 2b864541 | NO-BRIDGE |  |
| movoidb_lean | `IsMOvoid` | 2b864541 | has-bridge | bridge_nP_eq, nP_eq |
| movoidb_lean | `regCount` | b1e6562b | NO-BRIDGE |  |
| movoidb_lean | `IsDualRegularSystem` | b1e6562b | NO-BRIDGE |  |

## Layer 7 — unused-variable linter
linter (library): 0 warnings in 7 files
linter (scratch): 0 warnings in 0 files

## Verdict
| check | result |
|---|---|
| gate (layer 1) | PASS (33 declarations, standard axioms only) |
| tamper (layer 2) | 6/6 planted defects rejected, ALL TAMPERING TESTS REJECTED |
| baseline build | 6 of 6 files ok |
| conclusion mutations (layer 4) | **97/98 rejected** (97 by error, 0 by timeout/heartbeat); 1 SURVIVED, 0 unattributed |
| contradiction probe (layer 5) | 0 contradictory, 29 probed ok — no-hyp 13 |
| satisfiability (layer 8) | 12/42 certified [10 with hypotheses, 2 hypothesis-free binders, 0 closed], 30 unresolved, 0 stmt-invalid |
| satisfiability by linked hand-written witness (layer 8b, separate) | 0 theorems linked (0 not certified by layer 8); 0 rejected claims; layer 8 + 8b: 12/42 credited, 30 unresolved |
| hypothesis ablation (layer 6) | 82 needed, **2 unused**, 0 skipped, 0 timeout; bad controls 0 |
| linter, library (layer 7) | 0 warnings in 7 files |
| linter, scratch (layer 7) | 0 warnings in 0 files |
| bridge inventory (layer 9) | 9 notions, 1 has-bridge, 8 NO-BRIDGE (see inventory.md) |

unused hypotheses (check each by hand): `colSum_split`: (_hN : 0 < N), `type22_minus`: (hp : 3 ≤ p)

mutation survivors (classify by hand): `type4_nontrivial` [False->True@1]

satisfiability not certified (recorded as unresolved, not success): `array_row_total` (unresolved), `bridge_IsMOvoid` (unresolved), `bridge_linePts` (unresolved), `array_total_size` (unresolved), `bridge_colPts` (unresolved), `bridge_nP_eq` (unresolved), `bridge_hyp_sum` (unresolved), `bridge_fixed_line_ti` (unresolved), `bridge_regCount` (unresolved), `fixed_line_ti` (unresolved), `fixed_line_hyp` (unresolved), `fixed_pair_congr` (unresolved), `inv_caseF_even` (unresolved), `type4_nontrivial` (unresolved), `ss_C1_congr` (unresolved), `ss_C3_dvd` (unresolved), `mem_linePts` (unresolved), `mem_linesThrough` (unresolved), `mem_colPts` (unresolved), `mem_erase_inter` (unresolved), `linePts_card` (unresolved), `linesThrough_card` (unresolved), `sum_lines_card_eq` (unresolved), `ovoid_size` (unresolved), `colPts_eq_union` (unresolved), `nP_eq` (unresolved), `hyp_sum` (unresolved), `inv_mem_of_mem` (unresolved), `klein_regular` (unresolved), `erase_card` (unresolved)

## Note on the layer-8 pass (2026-12-22)

The first battery run (see report.log) was interrupted during step 2b after 2 of the 42 statements
(`colSum_split` SAT-CERTIFIED, `array_row_total` unresolved; kept as results_first_pass_partial.jsonl).
The remaining 40 statements were searched on 2026-12-22 01:27–02:04 UTC at the same commit `fe38dea` in a
git worktree `movoidb_lean_l8` whose six module files have the same SHA-256 as the battery files
(Frame 2b864541, Congruence 472efd7e, Arrays a9d70f92, Bridge e09a6578, Orbit fc5710d2, Regular b1e6562b),
with the same harness copy (`lc_mod.py`, OUT=l8run, SAT_BUDGET=60000, TRIES=3, local model qwen3:32b).
The two first-pass records were carried over, not re-run: the harness logged `step2b jobs: 42` and skipped
the two existing records. Logs: layer8_completion_20261222.log; per-statement status and the Frame-binder
column are in `layer8_statements.tsv`.

In the completion pass the statement builder had missed the two auto-implicit binders `{m : ℕ}` `{O : Finset G.Pt}`
of `erase_card`, whose existential statement failed to elaborate (`stmt-invalid`). The repair run
(layer8_erase_fix_20261222.log) adds only those two binder slots to the `erase_card` statement in memory —
the harness file is unchanged — after which the statement elaborates and the witness search reports
`unresolved`.

Final layer 8: 12 SAT-CERTIFIED (`root_identity_zero`, `root_identity_one` by a deterministic witness;
`colSum_split`, `inv_I1_arith`, `inv_I2_arith`, `root_group_conclusion`, `type4_congr`, `type22_minus`,
`ss_S1_congr`, `ss_S3_congr`, `ss_C2_dvd`, `card_modEq_fixed` by a model-proposed witness that Lean
accepted), 30 unresolved (26 of them carry a `G : Frame q` binder), 0 statement-invalid.

LEANCHECK DONE Mon Dec 21 11:36:02 PM UTC 2026
