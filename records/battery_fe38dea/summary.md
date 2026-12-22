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

