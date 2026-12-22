**Verdict: minor revision** — the counts and theorem names match the records, but one clause is not backed by the supplied records and three sentences need a qualifier or a disclosure.

**E1. -> OK**: The totals match `summary.md` (`sat 12, unres 30, invalid 0`, 42 theorems). The 12 certified names (2 deterministic, 10 model-proposed) match the `report.md` note, and none of them appears in the 30-item unresolved list.

**E2. -> OK**: The four named exceptions (`array_row_total`, `array_total_size`, `inv_mem_of_mem`, `type4_nontrivial`) are all in the unresolved list, and 26 + 4 = 30.

**E3. -> ISSUE (A)**: The "26 carry a `G : Frame q` binder" count rests only on the author's `report.md` note, and the identity of the four exceptions appears in no supplied record. I cannot confirm from these records that, for example, `fixed_pair_congr`, `inv_caseF_even`, `ss_C1_congr` and `ss_C3_dvd` carry the binder while `inv_mem_of_mem` does not. Add a per-statement binder list to the records, or cite the source lines.

**E4. -> ISSUE (C)**: In the VERIFICATION.md interpretation-gap sentence, "certifies 12 of the 42 statements" has the wrong object. It should read "certifies the joint satisfiability of the hypotheses of 12 of the 42 statements"; as written it can be read as certifying the theorems.

**E5. -> ISSUE (A/C)**: The "0 statement-invalid" figure holds only after the hand repair of the `erase_card` statement (`layer8_erase_fix_20261222.log`: `drop … stmt-invalid`, two binders added). The PAPER.md row does not mention this, and the VERIFICATION.md row only cites the log. Add a clause such as "after adding the two auto-implicit binders the builder missed for `erase_card`".

**E6. -> ISSUE (C, minor)**: "All 42 statements were searched in the completed pass" does not agree with the `report.md` note ("the remaining 40 statements were searched"), while the completion log shows `step2b jobs: 42`. State whether the two first-pass results were re-run or carried over, and make the three texts agree.

**E7. -> ISSUE (C, minor)**: For `type4_nontrivial`, VERIFICATION.md says "hypotheses expected to be unsatisfiable". Since the theorem is proved with conclusion `False`, its hypotheses are provably unsatisfiable and `unresolved` is the only possible outcome. Say that, and add the same qualifier to the PAPER.md row, which currently gives only "whose conclusion is `False`".

**E8. -> OK (A)**: "Unresolved is recorded as unresolved, not as a pass" is correctly stated in both rows. The Frame-binder parenthetical is offered as an observation, not as a proof of why the search failed, so it is not overstated.

**E9. -> OK (B)**: The Frame remark ("the development contains no term of this type") agrees with the existing sentence "no satisfiability witness for `Frame q` is given". The layer-8b record (`0 witness links, 0 rejected claims`) is unaffected, and no new coverage claim beyond 12 of 42 is made.

**E10. -> ISSUE (A, minor)**: `summary.md` step 2a reports `no-hyp 13`, and the changed text does not say which of the 12 certified statements are among them. For a statement with no hypotheses, SAT-CERTIFIED shows only that the binder types are inhabited. One clause saying so would prevent over-reading the 12.