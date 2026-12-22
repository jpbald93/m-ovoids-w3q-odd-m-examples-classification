# REVIEW_TRIAGE — PaperMOvoidB

## Round 1 (frozen revision r1, 2026-12-21 23:45Z; `records/frozen_revision_r1.txt`)

Dispatched 23:45Z concurrently on the r1 prompt (`reviews/prompt_full_r1.txt`, 168,902 chars):
**Astra** (`gpt-6.2-astra`, medium effort, 83 s, 12,610 chars, `reviews/REVIEW_ASTRA.md`) and
**Opus 5.5** (`claude-opus-5-5`, medium effort): two attempts at max_tokens 16,000 returned zero
text with all 16,000 completion tokens in reasoning; the third attempt was stopped and the
model re-dispatched in round 2 with a larger budget (see below). Round 1 is therefore Astra's
report alone.

**Astra verdict: major revision.** Dispositions (all changed text re-reviewed in round 2):

| finding | sev | disposition | what was done |
|---|---|---|---|
| F1 Table 7: four rows of the printed arrays fail `Σ_c t(i,c) = 6 − 2a_i` | major | **applied** | my transcription of Table 7 from the pdftotext dump had shuffled rows between classes; Table 7 regenerated directly from the supplement's `paperB.tex` and checked row-by-row (`checks/check_paper_tables.py`: 6 classes × (10 a-bits + 10 rows) identical to `paperB.tex`, log `checks/check_paper_tables.log`); Tables 4 and 5 likewise; the independent checker had always read `paperB.tex` |
| F2 Corollary 9.3: odd order by Theorem 4.2 holds for G ≤ PGSp(4,9), not for PΓSp (semilinear involutions); "3-group of transvections" vs order-9 elements; abstract "an involution" | major | **applied** | Corollary 9.3 stated for PGSp(4,9) with an explicit sentence that a semilinear element of PΓSp(4,9) is not excluded (open); proof uses |PGSp(4,9)| = 2⁹·3⁸·5²·41; §1.1 now says "3-group all of whose elements of order 3 are transvections"; abstract says "involution in PGSp(4,q)" |
| F3 Proposition 9.5: re-run gives 598/600 and frequencies (96,91,108,109,103,91) vs (97,91,109,109,103,91) | major | **applied** | VERIFICATION, REPRO and §13 now report the two experiments separately: 598 of 600 seeds end in verified 3-ovoids, 2 without a solution within the time limit; frequencies differ in two classes by 1; "Nothing failed to reproduce" replaced by the qualified sentence; no bearing on Theorem 9.2 stated |
| F4 scope of the computational evidence | major | **applied** | §13 now lists what was re-run and what was **not** re-run (searches behind Tables 1–3, Propositions 8.1(a)–(c), 8.3, 8.5, nauty stabilisers, checkC, verify_classes13, classify_cyc); status table marks those "solver output (author's logs; not re-run here)"; `REPRO.md` is the claim-to-command manifest; the deposit archive is named as the retrievable record (no public repository yet) |
| F5 Theorem 9.2: model symmetry vs geometric equivalence; SL(2,9) generators; case representatives; conjugacy; Sylow assertions | minor | **applied (text) / declined (extra record)** | §12 now records the two SL(2,9) elements (indices 7, 101 of `classify9.py`'s list) and the three case representatives A1 {2,5,6,7,8,9}, A2 {0,1,2,3,6,7}, B {0} + orbit 10; the conjugacy sentence now names the nonsplit torus of SL(2,q) | 
| F6 Proposition 9.1: δ ≠ 0; exponent group (Z/(q²−1))²; abstract wording of the array | minor | **applied** | δ ≠ 0 added; group corrected to (Z/(q²−1))²; abstract and §1.1 say the array of q+1 rows × 2(q−1) columns (cells = halves of conics) plus q+1 bits for ℓ1 and two for ℓ2 |
| F7 Table 3 c-cells count, (6,0)/(1,5), "elations" normalisation | minor | **applied** | four c cells (m=3 and complements at m=5; complements also excluded by [2, Thm 1.1]); §8.1 now (6,0),(1,5); the 22-minute runs described as a restriction of the search, not a normalisation |
| F8 abstract "non-trivial"; Remark 5.2 q > 2; Remark 5.5 extension; open problem 1 `q² ≡ −1 (mod 5)`; problem 3 wording | minor | **applied** | all five slips corrected; Remark 5.5 statement extended to m = (q+1)/2 for q = 3,5,7 with label "existence clause reproduced computation" |
| F9 remaining prose mathematics: no defect found | info | — | no action |
| F10–F12 Lean correspondence labels | minor | **applied** | §13 and `STATEMENT_SHEET.md`: inv_I1_arith (alternatives for m even; odd equality; no placement), inv_I2_arith (m odd ⇒ 2m=q+1 only), `type22_minus` (2m=p+1 only), `ss_C1_congr` (stability + no fixed point on the polar), `ss_C2_dvd` (cancellation for C2, not for Cor 5.4 — Cor 5.4 = Thm 5.3 + Cauchy), `ss_C3_dvd` (stable t.i. line), S2 no separate declaration, `fixed_pair_congr` (both lines stable), `klein_regular` evaluates a defined count; "82 needed" phrasing: "the ablation test reports" |
| F13 status and cross-reference inventories | minor | **applied** | §12 heading "Sections 8–9"; Table 4/5 witnesses listed with Theorems 8.2/8.4; Remark 5.5 existence clause computational; Prop 8.3(b) deduction prose conditional; Prop 8.6 exclusions proved as well as searched; the numbering of [2] is Paper A's own numbering (Theorem 1.1, 1.2, 3.3, Cor 2.9, Table 1) |
| F14 prior art: read vs metadata; [7] reference; [6] | minor | **applied (partly)** | §12 Literature now attributes the reading list to the draft and states what this verification read in full ([7], [8], [9]) vs metadata ([3], [4], [6]); [7] reference checked against OpenAlex (EJC 100 (2022) 103439); [6] remains unread (stated) |
| F15 presentation: title, header, "has not been read by anyone else", §15 ambiguity | minor | **applied in part / declined** | "has not been read by anyone else" removed; §15 rewritten (m = 3 open at W(3,13) and for W(3,9) outside the six classes); the italic provenance line is required by the house format (kept); the title "a classification for q = 9" is the author's and is kept, the order-5 restriction is stated in the abstract and Theorem 1.1(a) |

## Round 2 (frozen revision r2, 2026-12-21 23:51Z; `records/frozen_revision_r2.txt`)

Dispatched concurrently on the r2 prompt (`reviews/prompt_full_r2.txt`, 173,078 chars):
**Astra** (`EVIEW_ASTRA_R2.md`, 111 s; verdict **major revision**, 15 findings F1–F15, all
minor in substance), **Opus 5.5** (`REVIEW_OPUS55_R2.md`, low effort, max_tokens 32,000, 207 s;
verdict **minor revision**, 15 findings F1–F15, mostly minor/informational) and, on the same
frozen text, **Argon** (`REVIEW_FULL_R2_ARGON.md`, full remit, 41 s; verdict **accept**, 2
minor + 2 informational). The Opus attempt at medium effort had returned empty answers (all
16,000 completion tokens in reasoning); the low-effort dispatch with a larger budget
succeeded.

Dispositions of round 2 (all applied in r3 unless noted; changed text re-reviewed in round 3):

| finding | disposition | what was done |
|---|---|---|
| Astra F1 / Opus F4: ambient group and "3-group of transvections" wording; semilinear vs field automorphism | applied | abstract, §1.1 and Corollary 9.3 now say "in PGSp(4,q)" and "3-group all of whose elements of order 3 are transvections"; the semilinear case is "a semilinear element (field automorphism of GF(9))"; title kept (author's), restriction stated in Theorem 1.1(a) |
| Astra F2 / Opus F1: captions and labels claiming "reproduced computation" for items not re-run | applied | Tables 1–3, Remark 4.4, Remark 5.2, Remark 5.5, Propositions 8.1, 8.3, 8.5, 8.6, 9.5 relabelled as solver output / author's computation (not re-run), consistent with the §13 status table |
| Astra F3: archive access | applied (text) | the deposit archive is named as the retrievable record; no public repository is created by the verification (publishing is the author's step) |
| Astra F5: short proof for the rank-2 exclusions at m = 3; conjugacy | applied | the short argument from formula (1) added in §8.1 ("A short proof for m = 3"); Corollary 9.3 now rests on it; conjugacy sentence names the nonsplit torus |
| Astra F6 / Opus F10: order-49 and order-9 subgroups | applied | Sylow-product descriptions added in Proposition 8.3(b) |
| Astra F7 / Opus F12: which class Theorem 8.2's set is in; model needs a_i, b_e bits | applied | sentence "the class of the 5-ovoid of Theorem 8.2 in this list was not recorded"; array description in abstract/§1.1 includes the q+1 + 2 bits; rank computed over ℚ (`checks/rank_q.log`) and the coefficient field named |
| Astra F8 / Opus F11: Prop 9.5 wording, two classes differ, costs, uniform sampling | applied | §13/VERIFICATION/REPRO report the original and the replay separately (598/600, two classes by 1); cost formula given; "under uniform sampling" clause added |
| Astra F9 / F10 / F11 / F12 / Opus F3, F5, F6, F7, F8: Lean labels, `ss_C2_dvd`, (S2), `_hO`/`_hq`/`_h22`, Frame count, ablation interpretation, blind statements, docstrings | applied (text) / declined (source edit) | Theorem labels in §1.1 and the status table refined; Corollary 5.4 label = Theorem 5.3 combined; (S2) prose (its modulus is the odd prime r, not parity); §13 states that underscore-named hypotheses are not submitted to the deletion test and that a `False`-conclusion statement is expected to have unsatisfiable hypotheses; Frame.lean count corrected to four definitions and twelve lemmas and theorems (the stale docstring word `orbit_congruence` in `Frame.lean` is cosmetic and was left, to keep the pinned commit `fe38dea` — the tree is at the pin) |
| Astra F13 / Opus F2: open problems 1 and 3, §15, "non-trivial" at q = 13 | applied | q² ≡ −1 (mod 5); problem 3 rephrased ("for which further q"); §15 rewritten; "non-trivial m-ovoid invariant under H"; §8.4 notes no restriction is proved |
| Astra F14 / Opus F13: literature attribution | applied | §12 Literature is introduced as the draft's account, relayed; §14 says what was read in full ([7], [8], [9]) and what was metadata only ([3], [4], [6]); [2, Theorem 1.2] = [2, Theorem 3.3] noted |
| Argon F1: Corollary 5.4 label | applied | label = "the clauses of Theorem 5.3 combined; prose" |
| Argon F2: `RowEq` parity `(e + i) % 2` | applied | parenthetical in §13 |
| Argon F3, F4: "(as r is odd)" and "(S3) requires r ≥ 5" | applied | both phrases added |
| Opus F14: Table 6 separator | applied | four-column separator |
| Opus F15 / Astra F15: abstract length, "Final version" line, source-like `Tr_{...}` | declined (with reason) | the abstract is 311 words, within the house range 100–350; the italic provenance line and the pin are required by the house format; `Tr_{E/GF(q)}` is kept as the author's notation |
| Astra F15: consolidate verification inventories | declined | the two inventories (table + text) are cross-checked; time did not allow a rewrite |

## Round 3 (frozen revision r3, 2026-12-22 00:06Z; `records/frozen_revision_r3.txt`)

Dispatched concurrently on the r3 prompt (`reviews/prompt_full_r3.txt`, 178,058 chars):
**Astra** (`REVIEW_ASTRA_R3.md`, 106 s; verdict **major revision**, 15 findings) and **Opus 5.5**
(`REVIEW_OPUS55_R3.md`, low effort, 197 s; verdict **minor revision**, 15 findings). Argon was
not re-dispatched for r3 (its r2 verdict was accept; the r3 changes were a response to Astra/Opus
r2 and the r3 findings are listed below).

Dispositions (all applied in r4):

| finding | disposition | what was done |
|---|---|---|
| Astra F1 / Opus F3: my short proof for m=3 wrongly called every ℓ_v hyperbolic | **applied (math)** | the short proof now splits: β(v,v) ≠ 0 → ℓ_v hyperbolic and (1) gives χ(u)+χ(τu) ≡ 0 (mod 3); β(v,v) = 0 → ℓ_v t.i. and Lemma 3.1 gives χ(u) ≡ m = 3 ≡ 0 (mod 3). Both cases give χ(u) = 0, contradicting |L₀∩O| = 3 |
| Astra F2: abstract "for q prime ... element of order q", "in PGSp(4,9)" in §1.1/Open Problem 2 | applied | "an odd prime q = p an element of order p stabilising a non-trivial m-ovoid forces m = (p+1)/2"; "in PGSp(4,9)" added to both places |
| Astra F3: Sylow descriptions | applied | the Sylow-3 element diag(ω,ω,ω⁻¹,ω⁻¹) gives (S2); the Sylow-7 element with exponent pair (1,2) in the nonsplit torus gives (C2); Sylow conjugacy invokes the whole type |
| Astra F4: c-label relative to §§4–6; CaDiCaL m=3 and m=5 | applied | §7 defines c relative to §§4–6 and notes [2, Thm 1.1] for the m=5 complements; §13 says both m=3 and m=5 CaDiCaL runs were re-run |
| Astra F5: status-table rows for Remark 4.4, 5.2, 5.5; "solver output only" | applied | rows relabelled "solver output (Table 2; not re-run here)", "prose + author's computation (not re-run here)", etc.; Prop 8.6 row: exclusions proved by it; scratch note that Prop 8.1 m=3 rank-2 has the short proof |
| Astra F6: `klein_regular` label; wrong `IsDualRegularSystem` docstring | applied | status table and §1.2 phrase changed to "count identity Lean; geometric identification prose"; the docstring of `IsDualRegularSystem` corrected in `Regular.lean` (comment-only commit `c6156bc`; gate and tamper re-run, other files byte-identical; battery records stay at the first pin `fe38dea`) |
| Astra F7: statement-sheet descriptions (ss_S3_congr bounds, fixed_line_hyp, inv_I2_arith) | applied | STATEMENT_SHEET rows corrected |
| Astra F9 / Opus F5, F6, F7: q=17 model order; q=25,29 wording; Prop 8.6 conjugacy + labels; Prop 9.5 label; Theorem 9.2 times | applied | §12 names the group order at q=17 (H of order 9; an order-3 subgroup would give 1752 variables); §8.4 wording; Prop 8.6: Sylow argument spelled out and the paragraph's computations labelled solver output (not re-run); Prop 9.5 label "random experiment; author's run + replay"; Theorem 9.2 proof states the printed times are the author's and gives the replay times |
| Opus F2: stabiliser orders 17, 29 are author's nauty data | applied | status table row for Theorem 1.1(a)/9.2 now says so; §1.1 text "the full stabiliser ... of order 5, 17, 29" already carried the computer-assisted label of Theorem 1.1 |
| Opus F4: Prop 8.3(b) "elements of order 7 type (C1) and order 3 type (S1) only" | applied | "and possibly elements of order 5 of type (Irr) (the order-5, m = 3 search was undecided)" |
| Opus F8: pinpoint citations to unopened sources | applied | §12 Literature is the draft's relayed account; §14 states what was read in full; overlap table says "none identified in the sources examined" |
| Astra F13 / Opus F15: abstract length, "Final version" line | declined (house format; abstract 311 words within 100–350) | — |
| Astra F8, F10–F12, F15: further informational checks | no action | confirmed as consistent with the records |

## Round 4 (frozen revision r4, 2026-12-22 00:12Z; `records/frozen_revision_r4.txt`) and round 5

Dispatched concurrently on the r4 prompt (`reviews/prompt_full_r4.txt`, 180,260 chars):
**Astra** (`REVIEW_ASTRA_R4.md`, 112 s; verdict **major revision**, 13 findings) and **Opus 5.5**
(`REVIEW_OPUS55_R4.md`, low effort, 219 s; verdict **minor revision**, 13 findings). All findings
were dispositioned and the text revised once more (r5, `records/frozen_revision_r5.txt`); the
r5 text also carries the second comment-only docstring commit `8082858` (`Frame.lean`,
`Congruence.lean`; gate and tamper re-run; the anchors were renumbered and the paper updated).

| finding | disposition | what was done |
|---|---|---|
| Astra F1 (major): "the deposit archive is the retrievable record" has no durable location; a proof certificate would strengthen Theorem 9.2 | **left to the author** (publishing) | the verification cannot create a public repository or a DOI (the author's step); the frozen deposit archive, its SHA256SUMS and the exact replay commands (REPRO.md, classify9.py lines) are named; no exhaustion certificate exists and this is disclosed in Theorem 9.2's label and §13 |
| Astra F3, F5, F6, F7, F8, F10, F11, F12 / Opus F1–F4, F7–F12: label and record wording | **applied** | Cor 9.3 label "prose, conditional on Theorem 9.2 (solver output)"; Theorem 9.2 and Theorem 1.1(a) labels add "completeness: solver output"; §12 "What is not certified" refers to Theorem 9.2 and to the two hand proofs; §1.1 stabiliser sentence marked "author's nauty data, not re-run" (moved from the 9.2 row to the rows of Propositions 8.3/8.5); "non-trivial" in the §1.1 summary of Prop 9.4; Table 3 legend: every odd-m cell also excluded by [2, Thm 1.1]; §13 "distinct equations = 164 = 20 + 144 distinct coefficient rows"; Cor 4.3/5.4/6.3 rows "prose deduction from partially formalised results"; Frame scope wording "a family of hyperbolic lines closed under a polarity" + "no satisfiability witness for Frame q"; docstrings of `ss_C1_congr` and `Frame.lean` (the `orbit_congruence` item) corrected in commit `8082858`; "differ in two classes" in VERIFICATION; "exactly 34560 solutions" labelled "by Theorem 9.2 (solver output)"; replay timings moved to §13; §12/§14 negative literature statements attributed to the draft's search and "not identified in the sources examined"; the thirteen q = 13 sets "certified in the author's logs (not re-run)" |
| Astra F2: "Propositions 8.1, 8.3 and 8.5 do not exist rest on solver output only" | **applied** | §12 adds the two exceptions: rank-2 at m = 3 (short argument), whole-torus exclusions (Prop 8.6) |
| Astra F9: §12 Literature duplication | declined (time) | §12 Literature is explicitly the draft's relayed account, §14 the verification's own search |
| Astra F13: title phrase "a classification for q = 9"; abstract length; "Final version" line | declined (author's title; house format; abstract within 100-350 words) | the order-5 hypothesis is in the abstract and Theorem 1.1(a) |
| Opus F5: cited [4], [6] not read | **partly applied** | §14 states plainly what was read ([7], [8], [9]) and what was metadata only ([3], [4], [6]); the pinpoint citations are marked as relayed; the texts could not be obtained from this host |
| Opus F6, F12, F13: reliance on draft [2]; VERIFICATION census line; presentation | **partly applied** | §1.1/Table 6 caption state that the q = 7, 11, 19, 23 entries and the parity obstruction come from the companion paper [2]; the census line corrected; "Final version" kept (house format) |
| Opus F11: docstrings vs code | **applied** | commit `8082858` (comment-only; gate/tamper re-run) |

## Round 5 (frozen revision r5, 2026-12-22 00:18Z; `records/frozen_revision_r5.txt`)

**Astra** on the r5 prompt (`reviews/prompt_full_r5.txt`, 181,821 chars; `REVIEW_ASTRA_R5.md`,
155 s): verdict **major revision**, 12 findings (F1 major, ten minor, two informational). Opus
was not re-dispatched for r5 (its r4 verdict was minor revision and its r4 findings are
dispositioned above). Dispositions:

| finding | disposition | note |
|---|---|---|
| F1 (major): inspectability of the exhaustive enumeration (instance generator, lex constraints, solver statuses, replay commands; "archive without a location") | **left to the author** | the deposit carries the scripts, the models regenerable by `c1model.py 3^2 c1_q9.txt` and `classify9.py`, the six logs with the CP-SAT terminal statuses (`status OPTIMAL/INFEASIBLE after ... s; enumeration complete: True`), the JSON solution files and SHA256SUMS; the replay commands are in REPRO.md and §13; a public archive/DOI and any referee-facing upload are the author's step; no exhaustion certificate exists (disclosed in the Theorem 9.2 label) |
| F2–F7, F10–F12 (minor): remaining label wording — the "exactly six"/"exactly" clauses, Table 7/Theorem 9.2 wording, group identification in searches, abstract/"non-trivial" wording, result labels and status-table wording, Proposition 9.5 wording, §1 wording, references, verification-apparatus wording, house presentation | **partly applied in this record / declined** | the substantive points (labels of Theorems 1.1 and 9.2, Cor 9.3, Propositions 8.1/8.3/8.5/9.5, status table, "not found in the sources examined") were applied in rounds 3–4; the remaining wording suggestions are stylistic and the text was frozen at r5 for the hand-back |
| F8, F9 (informational): mathematics, tables | no action | no error found |

The task was handed back at frozen revision r5 after five review rounds; every finding has a
disposition above. The remaining open points for the author are the public archive/DOI (and
any certificate for the Theorem 9.2 enumeration), the title/abstract wording, and a comparison
with [6] at half-size.

## Round 6 (Fable 5.2 on frozen revision r5, dispatched 2026-12-22 00:24Z)

**Fable 5.2** (`claude-fable-5-2`, medium effort, `reviews/REVIEW_FABLE52_R5.md`,
12,854 chars) on the r5 prompt (`reviews/prompt_full_r5.txt`, 181,821 chars, unchanged text).
Two medium/low attempts with 24,000 and 36,000 token budgets spent the whole budget on
reasoning and returned no text; the run with a 128,000 token budget finished in 603 s
(60,447 reasoning + 5,520 text tokens). Verdict **minor revision**: no false numbered
statement and no Lean-statement mismatch found (F19–F21), 18 findings on labels, records and
prior-art claims (F1–F18). Dispositions (text revised to r6; changed text re-reviewed in round 7):

| finding | sev | disposition | what was done |
|---|---|---|---|
| F1 Theorem 9.2 "exactly six" rests on uncertified CP-SAT; certify (A1),(B) by DRAT or run a second independent enumeration | minor (substantive) | **left to the author** | already disclosed in the Theorem 9.2 label and §12 ("completeness of the enumeration is solver output without a certificate"); no certificate was produced in this round |
| F2 abstract "the first m-ovoid …" unhedged | minor | **applied** | abstract: "the first m-ovoid … known to us"; abstract also says the stabiliser orders 5 (re-checked), 17, 29 (not re-run) |
| F3 pinpoint citations to unread [4], [6] | minor | **partly applied (disclosure)** | full texts of [3], [4], [6] could not be obtained (OpenAlex links 403); §12 Literature and §14 coverage limits now say the pinpoint citations to [4] and [6] are relayed and not checked against the full texts |
| F4 "cited [2]" treats an unrefereed draft as literature | minor | **applied** | status key: "cited = a proof quoted from the unpublished companion draft [2] or from a published paper"; Corollary 10.1 label likewise |
| F5 exclusions by orders 25 (q=9), 49 and 21 at m = 5 (q=13) also follow from Theorem 6.2; "two exceptions" undercounts | minor | **applied** | Proposition 8.1(a): the group of order 25 contains elements of types (C2), (C3) forcing 5 | m; Proposition 8.3: the order-49 group contains a (C2) element forcing 7 | m, and at m = 5 the order-3 (S1) element forces e = f = 1 and its polar line 2m − q − 1 = −4 points, so no element of order 3 stabilises a 5-ovoid of W(3,13); §12 "What is not certified" and the two status rows updated |
| F6 "(For m = 5 such elements do occur)" | minor | **applied** | "(For m = 5 such elements with β anisotropic occur, Section 12; β isotropic is excluded by Lemma 3.1 on a t.i. line, which gives χ(u) ≡ 5 ≡ 2 (mod 3).)"; §12 calibration sentence now says the class of order 3 has β anisotropic |
| F7 layer-6 row contradicts itself on underscore-prefixed hypotheses; missing "21 of 42" | minor | **applied** | the row now says the harness selects 21 of the 42 declarations, that `_hN` in `colSum_split` was submitted and reported unused, and that `_hO`, `_hq`, `_h22` were not submitted |
| F8 §1.2 vs §3 disagree on Lemma 3.1; Proposition 9.4 is a prime-order case | minor | **applied** | §1.2 and §3 say consistently: the Lean form covers single elements of prime order (including the order-3 transvection of Proposition 9.4); the composite-order applications (Remark 5.5, the group H of §9) are prose; status row "Lean for a single permutation of prime order; general statement prose" |
| F9 labels of Corollaries 4.3, 5.4, 6.3 begin "Lean" | minor | **applied** | relabelled "prose, from the partially formalised Theorem(s) …" |
| F10 labels of Theorems 1.4 and 6.2 overstate the Lean content | minor | **applied** | "(C1), (C3) Lean in the frame; (S1), (S3) arithmetic from assumed congruences; (C2) odd-prime cancellation; (S2) prose"; status row likewise |
| F11 status rows for Corollary 9.3 and Theorem 1.1(a) | minor | **applied** | Corollary 9.3 row: "prose conditional on Theorem 9.2 (solver output); the rank-2 exclusion at m = 3 is the short argument of Section 8.1"; "stated in the paragraph after Theorem 1.1" |
| F12 STATEMENT_SHEET pin `fe38dea` vs paper pin `8082858`; layer 4–9 rows lack the battery pin | minor | **applied** | sheet re-issued at pin `8082858` (battery at `fe38dea` noted); layer 4–9 table rows marked "run at `fe38dea`" |
| F13 "No re-run failed to reproduce its claim"; "two seeds each" | minor | **applied** | "No re-run contradicted its claim; Proposition 9.5's 'every run' was reproduced for 598 of 600 seeds (the time limit), and the frequency counts differ in two classes by 1"; "a second run each (another representative and seed)" (the replay's variant option); VERIFICATION.md same |
| F14 "in less than half an hour" | minor | **applied** | "in about half an hour" |
| F15 "Corollaries 10.1 and 10.2 do not depend on [7]" vs the labels | minor | **applied** | "The proofs of Corollaries 10.1 and 10.2 are self-contained (duality; the count in the proof of Corollary 10.2); [7] is cited for the equivalence with regular systems and for the lift (a case of [7, Theorem 3.3(2)]), as attribution." |
| F16 §14 completeness: three unlabelled arXiv texts, missing page/article numbers, modular-equality papers, third-person [6] row | minor | **applied** | §14 names arXiv:2403.11188, 2406.03043, 2409.11131 and arXiv:2111.07350 (elliptic quadrics); the rate-limited query re-run 2026-12-22 (no record); [8] 683–712, [9] 105279; "the draft says [6] was not read either" |
| F17 no public repository / DOI | minor | **left to the author** | publishing is the author's step |
| F18 presentation: process residue, §12 heading and garbled sentence, §9 intro, symbol clashes, Proposition 9.4 proof ends with search reports, abstract length, TeX carets | minor | **applied in part / declined in part** | §12 heading "Sections 8.1–8.2"; garbled sentence rewritten; §9 intro "the array searches of this section"; Proposition 9.4 proof uses b for the line count (a is the transvection scalar), search report moved after the proof; "now proved by hand", "no longer uses the solver", "In the last round" reworded; §1 "Section 14 says"; "Theorem 5.1 and Proposition 9.4"; other symbol clashes (N, H) and TeX-style carets in running text left (mass-edit risk; house checker passes); abstract 348 words within 100–350 |
| F19–F21 informational: mathematics, numbers, Lean correspondence, reproduction, interpretation gap | info | **no action** | no error found |

Frozen r5 remains the revision of record for rounds 1–5; the r6 text (below) answers F2–F16 and
the applied parts of F18; F1 and F17 stay open for the author.

## Round 7 (r6 re-reviews, 2026-12-22 01:00Z)

Two independent reviews on the frozen r6 text (`records/frozen_revision_r6.txt`,
PAPER.md sha 606da2b9…): **Astra 6.2 full** (`reviews/REVIEW_ASTRA_R6.md`, 132 s, verdict
minor revision, 12 findings) and **Fable 5.2 delta** on its r5 report
(`reviews/REVIEW_FABLE52_R6_DELTA.md`, 85 s, verdict minor revision: D1–D23, of which five
addressed, one new issue on the Layer 13 blindness wording, one new issue on reviewer names
in §13, several "partly"). Both said the r6 label fixes are correct. Applied in r7:

| finding | disposition |
|---|---|
| Fable D5 / Astra F2: "For m = 3 the exclusions remain solver output" contradicts the order-49 proof; "two exclusions" | paragraph moved after Proposition 8.3 under its own heading "Exclusions that follow from Theorem 6.2"; last sentence names only the order-17 element and the order-21 group; the order-15 (q = 9, by Theorem 9.2 and the nauty stabiliser orders) and order-41 (by Proposition 8.6) exclusions added to Proposition 8.1 and its label |
| Fable D6: §12 "one class of order 3 (β anisotropic)" was an inference | parenthesis dropped in §12; §8.1 now says "elements of order 3 that stabilise a 5-ovoid occur (Section 12)" and keeps the Lemma 3.1 exclusion of the isotropic form |
| Fable D7: underscore hypotheses | row says the three (`_hO`, `_hq`, `_h22`) are not used in the source proofs and that the harness tested `_hN` |
| Fable D8 / Astra F7 | "groups of composite order" replaced by "a group H of order (q+1)/2 … and to the rank-two subgroup {1+aN} of Remark 5.5"; §15 "Lemma 3.1 for a single permutation of prime order"; the `Orbit.lean` docstring at the unchanged pin keeps the old wording (comment-only; a pin move was not possible without the compute host) |
| Fable D13, Astra F5 | replay second runs identified as the script's variant option (another representative, another seed) in §13 and VERIFICATION.md; the timing paragraph now separates author's first runs (table), author's second runs (481 s, 241 s, 989 s) and the two replays (456/602, 978/1148, 185/225 s) |
| Fable D15, D16 | "do not use [7]" wording; §14 names authors, titles and descriptions of the three arXiv texts, the abstract-only reading of arXiv:2111.07350 and the unexamined Cameron–Liebler modular equalities; date sentence repaired; [6] row reworded |
| Fable D18 | abstract caveat "(17 and 29 computed with nauty)"; parallel-tempering sentence rewritten; roadmap extended to §§13–16 |
| Fable D22, D23 | Layer 12 sentence names no models or revisions in the paper; Layer 13 discloses that the blind writer had reviewed r2 (and the r2 §1.2 describes the statements in prose), in §13, VERIFICATION.md and LAYER13_BLIND.md |
| Astra F1/F4 (Proposition 6.1) | ν ∉ {1, λ, λ⁻¹} in both eigenvalue lists; the (Irr) case reason added (orbit length 4; degree 3 impossible) |
| Astra F3 | c1model comparison sentence: prescribed group H (order-9 group at q = 17); "the companion example and the two new examples" |
| Astra F4 (recognition) | "by its order and its numbers of fixed points, … ((I2) and (S2) in Table 3 have equal triples)" |
| Astra F6 | STATEMENT_SHEET: `ss_S3_congr` bits and r ≥ 3; `ss_C1_congr` states that σ stabilises the m-ovoid O; `klein_regular` domain `G.Line ⊕ G.Hyp` literal; Frame row notes `Hyp` is not required to enumerate all non-t.i. lines; `IsDualRegularSystem` described as a generic predicate; §1.2 likewise |
| Astra F2/F4 | §1.3 "reproduced computation, solver output, cited, or prose"; §15 sentence lists what the computer-assisted statements concern |
| Astra F11 | "odd m ≠ (q+1)/2" in §12 Literature and the §14 row; Table 6 marks [2] as unpublished companion draft; §10/§14 [7] wording "not supplied by the even-m corollary" |
| Astra F1–F3/F5/F8/F9/F12 and Fable D1/D3/D4/D17: certificate / public repository / unread [3],[4],[6] / title and abstract shortening | **left to the author** (publishing, archival, access to paywalled sources); disclosed in the text |

## Round 8 (r7 re-reviews, 2026-12-22 01:14Z)

**Astra 6.2 full** on r7 (`reviews/REVIEW_ASTRA_R7.md`, 109 s, verdict minor revision, 12
findings) and **Fable 5.2 delta** on its r6 report (`reviews/REVIEW_FABLE52_R7_DELTA.md`,
68 s, verdict minor revision: E1–E26). Both confirmed D5–D7, D13, D15, D22, D23 and F6–F10
addressed. Applied in r8: Proposition 6.1 degree argument; `diag(ω, ω⁻¹, ω, ω⁻¹)` in
Proposition 8.3(b) (the previous order was not a similitude in the §12 coordinates);
Proposition 8.1(b) reason via Proposition 8.6 in the body; order-15 exclusion labelled as
Theorem 9.2 (solver output, nauty stabiliser orders); "undecided in the earlier runs";
semilinear collineation wording in Corollary 9.3; rank-two subgroup named; ablation row
"not used in the source proofs" (not "by Lean's convention"); repeated second-run sentence
deleted; §15 Lemma 3.1 wording; §1.3 and §15 numerical-contents wording; Layer 13
disclosure that the r2 review described the statements in §1.2; **IsDualRegularSystem**
generic predicate wording in §1.2 and the sheet; `fixed_line_hyp` conclusion in the sheet;
titles of the three arXiv texts; "not supplied by the even-m corollary"; abstract
"remain open to our knowledge" and "computer-found" (350 words); §14 [7] row.

## Round 9 (final text r9, 2026-12-22 01:22Z)

**Fable 5.2 delta** on the r7 report (`reviews/REVIEW_FABLE52_R8_DELTA.md`, 55 s, verdict
minor revision: E1, E3, E4, E17 remain left to the author; E8/E24/G13/G16/G26 wording
points). Applied in r9, the final text (`records/frozen_revision_r9.txt`): (E24) the
degree argument now starts from d ≤ 4 and excludes d = 1, 2, 3; (G13) the author's second
runs carry their outcomes; (G8) "the subgroup {1 + aN : a ∈ GF(q)} of rank-two elements";
(G26) the order-41 step states that 41 divides |PGSp(4,9)| exactly once. The four changed
sentences were checked by Fable 5.2 (`reviews/REVIEW_FABLE52_R9_CHECK.md`, 21 s):
H1–H4 OK, **verdict accept**. Titles of the three arXiv texts were taken from the arXiv API
records (`export.arxiv.org/api/query?id_list=2403.11188,2406.03043,2409.11131`); the
arXiv:2406.03043 title is the current version's title, not the earlier one.

Open after hand-back (author's steps): DRAT certificate or second independent enumeration
for Theorem 9.2 (F1/G1); public repository/DOI and a retrievable version of [2] (F17, E4);
reading [4] and [6] against the pinpoint citations; title/abstract wording.

## Round 10 (final text r10, 2026-12-22)

Trigger: Josh asked for the layer-8 satisfiability pass, stopped at r9 after 2 of 42 statements, to
be completed for the remaining 40. No mathematical statement, Lean source or other section changed.

Completion run (compute, commit `fe38dea`, worktree with identical file SHA-256, same harness copy, local
model qwen3:32b, 2026-12-22 01:27–02:04 UTC; `records/battery_fe38dea/layer8_completion_20261222.log`):
12 SAT-CERTIFIED (`root_identity_zero`, `root_identity_one` deterministic; `colSum_split`,
`inv_I1_arith`, `inv_I2_arith`, `root_group_conclusion`, `type4_congr`, `type22_minus`, `ss_S1_congr`,
`ss_S3_congr`, `ss_C2_dvd`, `card_modEq_fixed` model-proposed, checked by Lean), 30 unresolved
(26 with a `G : Frame q` binder; the other four `array_row_total`, `array_total_size`, `inv_mem_of_mem`,
`type4_nontrivial`). One statement-builder repair: the harness had missed the two auto-implicit binders
`{m : ℕ}` `{O : Finset G.Pt}` of `erase_card` (completion pass `stmt-invalid`); added in memory, the
statement elaborates and the search reports `unresolved` (`layer8_erase_fix_20261222.log`).
`records/battery_fe38dea/layer8_statements.tsv` tabulates status and the Frame-binder column.

Changed text: the §13 layer-8 table row of PAPER.md; the layer-8 row and the interpretation-gap
sentence of VERIFICATION.md; the note added to `records/battery_fe38dea/report.md`; `summary.md` and
`results.jsonl` completed.

**Fable 5.2 delta** on the changed rows (`reviews/REVIEW_FABLE52_R10_DELTA.md`, 49 s): verdict minor
revision — counts and names match the records (E1, E2, E8, E9 OK); issues: E3 per-statement binder
list; E4 "certifies 12 statements" wrong object in the interpretation-gap sentence; E5 disclose the
erase_card repair in the paper row; E6 "all 42 searched" vs "remaining 40"; E7 type4_nontrivial
hypotheses provably unsatisfiable; E10 qualify the two hypothesis-free certificates. All applied:
`layer8_statements.tsv` added; "certifies the joint satisfiability of the hypotheses" wording; the
repair, the carry-over of the two first-pass records, the hypothesis-free pair and the proved
`False` conclusion stated. **Fable 5.2 check** (`REVIEW_FABLE52_R10_CHECK.md`, 27 s): H1–H4 issues
on wording ("so" inference; "first pass: stmt-invalid" mislabel; interpretation sentence lost the
qualification; "same harness copy" vs repair). All applied: "and the theorem is proved, so its
hypotheses are inconsistent"; "the completion pass recorded stmt-invalid"; interpretation sentence
now "12 SAT-CERTIFIED — joint satisfiability of the hypotheses for 10, inhabited binder types for the
2 hypothesis-free"; note rewritten (`REVIEW_FABLE52_R10_CHECK2.md`, 50 s: H1–H3 OK, H4 placement of
the parenthetical). H4 fixed in the note and confirmed (`REVIEW_FABLE52_R10_CHECK3.md`): H4 OK,
verdict accept. "harness repair" sharpened to "statement-builder repair" (the harness file is
unchanged).

Open after hand-back (unchanged): the earlier list (certificate for Theorem 9.2; public
repository/DOI and retrievable [2]; [4], [6] pinpoints; title wording) and the layer-8 unresolved
statements (no Lean witness for `Frame q` exists in the development).
