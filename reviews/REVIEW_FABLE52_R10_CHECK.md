**H1 — ISSUE:** the counts are consistent (2 + 10 = 12 certified, 12 + 30 = 42, 26 + 4 = 30), but "conclusion `False`, so its hypotheses are inconsistent" does not follow from the conclusion alone; it needs "conclusion `False` and the theorem is proved (Lean-checked), so its hypotheses are inconsistent and no witness can exist".

**H2 — ISSUE:** the same `type4_nontrivial` wording applies, and "(first pass: `stmt-invalid`)" for `erase_card` contradicts the same row's statement that the first pass recorded only `colSum_split` and `array_row_total`; say "first attempt in the completion pass" or whatever the logs actually show.

**H3 — ISSUE:** "certifies the joint satisfiability of the hypotheses of 12 of the 42 statements" drops the qualification made in H1 and H2 that two of the 12 are hypothesis-free and certify only that the binder types are inhabited; write "of 10, plus 2 hypothesis-free" or similar.

**H4 — ISSUE:** the carried-over statement is consistent with H1 and H2 (42 jobs, 2 skipped, 40 searched), but "with the same harness copy" sits against the `erase_card` statement-builder repair reported in H1 and H2 unless this paragraph or the next says the repair was applied for the `layer8_erase_fix` run.

E-items: I do not have the text of E1–E10 in this conversation, so I cannot map by number and give status by topic instead — Frame-binder count traceable to records: addressed; first-pass carry-over: addressed; `erase_card` repair: partly (the "first pass" label in H2, "same harness copy" in H4); `type4_nontrivial`: partly (the "so" inference); hypothesis-free pair: partly (not carried into H3).

I checked the sentences only against each other and your change description, not against `results.jsonl`, the logs or `layer8_statements.tsv`.

**Verdict: minor revision**