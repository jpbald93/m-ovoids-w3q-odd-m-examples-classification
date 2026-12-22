H1 — OK: the inference is now valid (a proved theorem with conclusion `False` does make its hypotheses jointly unsatisfiable), and listing `type4_nontrivial` among the four unresolved statements without a `G : Frame q` binder is consistent in both files.

H2 — OK: PAPER.md and VERIFICATION.md now both attribute the `erase_card` `stmt-invalid` record to the completion pass and the `unresolved` result to the repair log, and the counts reconcile (2 first-pass + 40 completion = 42; 2 + 10 = 12 SAT-CERTIFIED; 30 unresolved = 26 + 4).

H3 — OK: the sentence now separates joint satisfiability for 10 from inhabited binder types for the 2 hypothesis-free statements, matching both table rows.

H4 — ISSUE: the "same harness copy" claim is now reconciled with the repair, but the carried-over-records parenthetical was inserted mid-phrase ("at the same commit `fe38dea` in a (the two first-pass records … `layer8_statements.tsv`) git worktree `movoidb_lean_l8`"), so the sentence is broken and the parenthetical should move to after the sentence.

One smaller wording point under H4, which you may choose to leave: report.md says the fix was applied "in memory" with the harness file unchanged, while PAPER.md and VERIFICATION.md call it "one harness repair". That is not a contradiction, but a reader could take "harness repair" to mean the file was changed.

**Verdict: minor revision**