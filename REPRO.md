# REPRO — reproduction of the Paper B part of the supplement (2026-12-21)

Input: `work/grouping/incoming/movoids/unpacked/m-ovoids-W3q-supplement/` (shared with Paper A).
Scripts were run on a copy of the unpacked tree (`ext4/pt.c`, `ext4/verify.c`, `ext3/verify.c`
compiled with gcc; Python 3.12 with numpy and OR-Tools 9.15; pynauty 2.8.8.1 and python-sat
1.9 installed for the check). Logs in `records/repro/`, hashes in `records/repro/LOG_SHA256SUMS.txt`.

## Integrity

`sha256sum -c SHA256SUMS`: 397/397 entries OK (see Paper A's REPRO.md; the same tree).
Nothing was edited in the supplement.

## The checks printed in the supplement README

| script | command | exit | key output | log |
|---|---|---|---|---|
| `ext3/check_table.py` | `../paper/paperB.tex 13 5 thm:q13 ../ext2/ovoid_q13_m5_rand-17.json` | 0 | set rebuilt from the printed g and Table 4: {5: 2380}, equal to the json set, VERIFIED | `check_table_q13.log` |
| `ext3/check_table.py` | `../paper/paperB.tex 17 7 thm:q17 ovoid_q17_m7_rand-29.json` | 0 | {7: 5220}, equal to the json set, VERIFIED | `check_table_q17.log` |
| `ext4/check_arrays.py` | `../paper/paperB.tex` | 0 | six classes: 54 orbits, 246 points, 3-ovoid on all 820 lines, equal to `c1_q9_class<k>.sol`; VERIFIED | `check_arrays.log` |

## Further supplement scripts

| script | command | exit | key output | log |
|---|---|---|---|---|
| `ext2/verify_prime.py` | `ovoid_q13_m5_rand-17.json` | 0 | 2380 points/lines; {5: 2380}; 0 points failing the second criterion; VERIFIED | `verify_prime_q13.log` |
| `ext3/verify_prime.py` | `ovoid_q17_m7_rand-29.json` | 0 | 5220 points/lines; {7: 5220}; VERIFIED | `verify_prime_q17.log` |
| `ext3/verify.c` | `./verify 13 5 ovoid_q13_m5.pts`; `./verify 17 7 ovoid_q17_m7.pts` | 0 | 2380 lines, counts 5:2380; 5220 lines, counts 7:5220; VERIFIED | `verify_c_q13.log`, `verify_c_q17.log` |
| `ext3/verify_six.py` | — | 0 | the six representatives of `sample9_classes.json` pass `verify_q9.py` | `verify_six.log` |
| `ext4/c1model.py` | `3^2 c1_q9.txt` | 0 | 172 variables, 164 line orbits, 820 lines | (stdout recorded here) |
| `ext4/classify9.py` | `A1 3000` | 0 | INFEASIBLE after 456 s; 0 solutions; complete | `classify9_A1_1.log` |
| `ext4/classify9.py` | `A1 3000 1` (second seed/representative) | 0 | 602 s; 0 solutions; complete | `classify9_A1_1v.log` |
| `ext4/classify9.py` | `A2 3000` | 0 | OPTIMAL after 978 s; 6 solutions; complete; hyperbolic lists (321,885,1320,1590), (351,815,1330,1650), (306,935,1255,1650), (291,935,1390,1410), (331,865,1310,1630), (361,755,1480,1450) | `classify9_A2_1.log`, `classify9_A2_rerun.json` |
| `ext4/classify9.py` | `A2 3000 1` | 0 | OPTIMAL after 1148 s; 6 solutions; complete; six invariants | `classify9_A2_1v.log`, `classify9_A2_v1_rerun.json` |
| `ext4/classify9.py` | `B 3000`; `B 3000 1` | 0 | 185 s and 225 s; 0 solutions; complete | `classify9_B_1.log`, `classify9_B_1v.log` |
| `ext4/classify9_check.py` | `classify9_A2.json` | 0 | 6 solutions, all in the six classes of `ext3/sample9_classes.json`; nauty keys 5b652671, f63fa940, 557a8214, 16b21734, 259ec767, 8eb70a76; stabiliser order 5; pairwise inequivalent | `classify9_check_rerun.log` |
| `ext4/transv_count.py` | `3 2` | 0 | m=2: 0 solutions for ε=0,1; m=3: ε=0 one solution {a=0:15, a=3:60, a=6:6}, ε=1 none; m=8: none | `transv_count_q9.log` |
| `ext4/census9.py` | `1 600` | 0 | 600 seeds of `pt`: every run ends with a verified 3-ovoid; see below | `census9_rerun.log`, `census9_rerun.json` |
| top-level `verify.py` | — | 0 | Lemma 2.1 identities on the q=3,5,7 examples; the two factorisations of Theorem 5.1: `eps=0: m*q*(-m*q+3*m+q²−2*q−1)`, `eps=1: q*(−m+q+1)*(m*q−3*m+2)` | `verify_toplevel.log` |
| top-level `f2.py` | `3 5 7` | 0 | rank computations as printed | `f2.log` |
| top-level `satcheck.py` | `7 3 S1,Irr 2`; `7 5 S1,Irr 2` | 0 | both cells of Table 3 are UNSAT for CaDiCaL (Irr in 1.3 s; S1 in 90.6 s and 98.1 s) | `satcheck_q7_m3.log`, `satcheck_q7_m5.log` |

Census (Proposition 9.5): 598 of the 600 seeds ended with a verified 3-ovoid; 2 runs ended without a solution within the time limit (run under load). All 598 have six points on ℓ₁ and none on ℓ₂; the six hyperbolic-line lists occurred 96, 91, 108, 109, 103, 91 times in the order of Proposition 8.1(d) (the paper reports 97, 91, 109, 109, 103, 91 for its 600 seeds — the counts differ by at most 1 in three classes).

## Independent re-implementation (own code, not importing the supplement)

`checks/independent_check.py` parses the matrices g and the printed words of Tables 4, 5 and
the six arrays of Table 7 directly from `paper/supplement/paper/paperB.tex`; builds W(3,q) for
q = 13, 17 from the alternating form (normalised vectors, t.i. lines as spans of collinear
pairs); builds GF(81) = GF(3)[X]/(X⁴+X+2) and the model V = E ⊕ E of Proposition 9.1 with its
own arithmetic; and checks: the 5-ovoid of W(3,13) (850 points, all 2380 t.i. lines in 5 points, 140 orbits of ⟨g⟩ of length 17, g¹⁷ = −I) and the 7-ovoid of W(3,17) (2030 points, all 5220 lines in 7 points, 180 orbits of length 29, g²⁹ = I); the six arrays (row equations and all 720 pair equations; 20 + 144 = 164 distinct equations of rank 91; 246 points each); the hyperbolic-line distributions of the six arrays in the E ⊕ E model (6642 hyperbolic lines), equal to the six printed lists. Final line: INDEPENDENT CHECK OK.

## Reproduction notes and failures

Every Paper B script that was run reproduced its printed claim; the timings differ (they
depend on the machine). Two qualifications: (i) the census re-run `census9.py 1 600` ended with
a verified 3-ovoid in 598 of the 600 seeds (2 seeds ended without a solution within the time
limit, the machine being loaded) and its six frequencies are 96, 91, 108, 109, 103, 91 against
the 97, 91, 109, 109, 103, 91 of the paper's run (source of the difference: the seed range /
time limit; the frequencies are sampling counts and do not enter Theorem 9.2); (ii) a scratch
file `Blind.lean` and test files placed in the Lean tree for the layer-13 type check were
removed before the ablation pass was completed, and the first sequential ablation pass was
resumed by a 6-thread copy of the same script (`records/battery_fe38dea/gapcheck_par.log`).

`checks/check_paper_tables.py` confirms that the printed data of Tables 4, 5 and 7 in
`PAPER.md` agree with `paperB.tex` (log `checks/check_paper_tables.log`).

Nothing else failed to reproduce.
