# NUMBERS — where each number of Paper B comes from

| number | value | source / command |
|---|---|---|
| points and t.i. lines of W(3,q) | (q+1)(q²+1) | 2380 (q=13), 5220 (q=17), 820 (q=9) — `verify_prime.py`, `verify_q9.py`, `checks/independent_check.py` |
| hyperbolic lines of W(3,q) | q²(q²+1) | 6642 (q=9), from `census9.py`, `checks/independent_check.py` |
| 5-ovoid of W(3,13) | 850 points = 5·170, 50 orbits of ⟨g⟩ (g^17 = −I), 140 point orbits | `ext3/check_table.py … 13 5 thm:q13 …`, `ext2/verify_prime.py` |
| 7-ovoid of W(3,17) | 2030 points = 7·290, 70 orbits of ⟨g⟩ (g^29 = +I), 180 point orbits | `ext3/check_table.py … 17 7 thm:q17 …`, `ext3/verify_prime.py`, `verify.c` |
| 3-ovoids of W(3,9) | 246 points; six classes; hyperbolic lines (351,815,1330,1650), (321,885,1320,1590), (291,935,1390,1410), (306,935,1255,1650), (331,865,1310,1630), (361,755,1480,1450) | `ext4/check_arrays.py`, `ext4/classify9*.log`, `ext3/verify_six.log`, `checks/independent_check.py` |
| model of Prop 9.1 at q=9 | 172 unknowns, 164 equations (20 row + 144 distinct pair), rank 91; 720 pairs (α,β); 10×16 arrays | `ext4/c1model.py 3^2 c1_q9.txt`, `checks/independent_check.py` |
| N(H) and induced group at q=9 | 28800; 5760 on 172 labels; PΓSp(4,9) = 6886425600; stabilisers of the cases 192, 32, 288 | `classify9*.log`, `stab.py 3^2` |
| enumeration times | 456/602 s (A1), 978/1148 s (A2), 185/225 s (B); paper's 319/959/165 (second 481/989/241) | `records/repro/classify9_*.log` |
| transvection counts at q=9 | m=2 none; m=3 ε=0: {0:15, 3:60, 6:6}; ε=1 none; m=8 none | `ext4/transv_count.py 3 2`, `transv_count_q9.log` |
| census Prop 9.5 | 600 seeds; all 3-ovoids; frequencies 97, 91, 109, 109, 103, 91 (paper's); re-run see REPRO | `ext4/census9.py 1 600`, `records/repro/census9_rerun.log` |
| 5-ovoid classes at q=13 | 13 lists of hyperbolic-line numbers; stabiliser 17 | `verify_classes13.log`, `census13*.log` |
| Theorem 5.1 identities | ε=0: m q (q²−2q−1−m(q−3)); ε=1: q(q+1−m)((q−3)m+2) | `verify.py`, `root_identity_zero/one` |
| Lemma 2.1 identities | (a),(b),(c) on q=3,5,7 examples | `verify.py` |
| tables 1–3 | q = 3, 5, 7 cells; two c entries of Table 3 UNSAT by CaDiCaL | `table_q3_all.log`, `table_q5_all.log`, `table_q7_all.log`, `satcheck_q7*.log` |
| regular systems | Q+(5,9) 6-, Q+(5,13) 10-, Q+(5,17) 14-regular | Corollary 10.2 |
| Lean | 1,027 lines in six files; 33 gate declarations; 42 theorem statements audited; 98 mutants; battery numbers in VERIFICATION.md | `records/battery_fe38dea/` |
