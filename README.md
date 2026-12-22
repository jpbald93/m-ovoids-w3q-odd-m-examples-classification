# PaperMOvoidB deposit

*m-ovoids of W(3,q) with m odd for q ≡ 1 (mod 4): new examples, a classification for q = 9 and
collineations, with a Lean 4 core* (house format of the manuscript of 20 December 2026; pinned
Lean commit `8082858`; battery records at the first pin `fe38dea`).

* `PAPER.md`, `paper.pdf`, `paper.tex` — the paper and its LaTeX source.
* `GATE.md`, `SCOUT.md` — the stage-0 prior-art gate on the frozen 43-row claim sheet and its search log.
* `STATEMENT_SHEET.md` — every numbered result and its label (Lean, reproduced computation, solver output,
  cited, prose, open) and its Lean declaration.
* `VERIFICATION.md` — the Lean battery (layers 1–9), layers 10–15, reproduced computations and what was not re-run.
* `LAYER14.md`, `LAYER15_CLAIMS.md` — the layer-14 restatement audit and the layer-15 claim-by-claim table from `GATE.md` (added 2026-12-22 on the final text).
* `REPRO.md`, `records/repro/` — reproduction of the Paper B part of the shared supplement, with logs and SHA-256.
* `LAYER13_BLIND.md`, `layer13/`, `records/PaperMOvoidBBlind.lean` — the blind re-formalisation (writer: a
  model that wrote neither the Lean nor the reviews; extract, prompt, reply, timing).
* `REVIEW_TRIAGE.md`, `reviews/` — the overlapping reviewer reports (Astra 6.2, Opus 5.5, Argon,
  Fable 5.2), prompts and logs, and the disposition of every finding.
* `lean/` — Lean 4 sources at the pinned commit: `MOvoidB/Frame.lean`, `MOvoidB/Orbit.lean`,
  `MOvoidB/Congruence.lean`, `MOvoidB/Arrays.lean`, `MOvoidB/Regular.lean`, `MOvoidB/Bridge.lean`,
  `MOvoidB.lean`, `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`, `gate.sh`, `tests/tamper.sh`, `Check.lean`.
* `checks/` — independent re-implementation `independent_check.py` (Theorem 8.2, Theorem 8.4, Table 7,
  the model of Proposition 9.1, the hyperbolic-line distributions) and its log.
* `records/` — battery report and raw records (`records/battery_fe38dea/`), reproduction logs.
* `supplement/` — the shared supplement zip as shipped (`m-ovoids-W3q-supplement.zip`; the README inside
  maps folders to papers).
* `NUMBERS.md` — every number in the paper with the command that produced it.

Verify from a fresh unpack:

```
sha256sum -c SHA256SUMS
cd lean && bash gate.sh && bash tests/tamper.sh     # needs Lean 4.25.0 + Mathlib at the pinned rev
cd ../checks && python3 independent_check.py ../supplement/m-ovoids-W3q-supplement.zip   # after unzip; pass the tex path
```
