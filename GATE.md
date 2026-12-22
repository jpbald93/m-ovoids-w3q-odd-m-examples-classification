---
paper: PaperMOvoidB
gate_version: 1
claims_frozen_at: 2026-12-21T22:50:00Z
prior_art_started_at: 2026-12-21T22:50:30Z
prior_art_finished_at: 2026-12-21T22:58:00Z
formalization_started_at: 2026-12-21T22:59:00Z
decision: REFRAME
---

# GATE — PaperMOvoidB: m-ovoids of W(3,q) with m odd for q ≡ 1 (mod 4): new examples, a classification for q = 9, and collineations

**Timing disclosure.** Pre-formalisation gate. The draft (`m-ovoids-paper-B-odd-m-examples.pdf`, Draft 20 December
2026, 24 pp; text `B.txt`) and the shared supplement predate this gate; no `.lean` file for this paper existed
before the gate (`formalization_started_at` is `null` at freeze time). The claim sheet was transcribed from
`B.txt` lines 1–1897 and the supplement README; the first search queries (`scout/arxiv_search.log`,
`scout/oa_search.log`) were run from 22:45Z and the sheet was frozen at 22:50Z before any verdict was written;
the verdicts were recorded after the freeze. `paper/NUMBERING.md` maps the combined-draft labels used by the
supplement to the Paper B numbers used here (combined Lemma 3.1 → Lemma 2.1, combined Theorem 5.2 → Theorem 4.2,
combined Theorem 6.1/6.3/7.2 → Theorem 5.1/5.3/6.2, combined Lemma 2.1 → Lemma 2.2, combined Theorem 8.5 → Paper A,
combined Proposition 8.12 → Proposition 9.1, combined Theorem 8.13 → Theorem 9.2, combined Theorem 8.9 →
Theorem 8.4, combined Theorem 8.7 → Theorem 8.2, combined Proposition 8.6/8.8/8.10/8.11 → Proposition
8.1/8.3/8.5/8.6). The gate audits the paper's own priority statements as rows (C43).

**Scope.** Rows per numbered statement and computation record of Paper B. `lean name` is the planned declaration
(or `—` where the row is cited / reproduced computation / prose / open, not a Lean target). *Companion* = Paper A
(`AFM/PaperMOvoidA`, the same supplement; its results are cited as [2] here).

## Claim sheet (frozen at `claims_frozen_at`)

| id | claim (hypotheses as the statement has them) | lean name (planned) | relies on |
|----|----------------------------------------------|---------------------|-----------|
| C1 | **Thm 1.1(a)** (= Thm 9.2, computer-assisted). Up to PΓSp(4,9) there are exactly six 3-ovoids of W(3,9) admitting an automorphism of order 5 (the six sets of Prop 8.1(d) and Table 7); each has stabiliser of order 5 | — (reproduced computation) | C34, C26, C18, C11 |
| C2 | **Thm 1.1(b)** (= Thm 8.2). W(3,13) has a 5-ovoid (the union of 50 orbits of the printed matrix g of order 17) and hence a 9-ovoid; it has an m-ovoid for every 2 ≤ m ≤ 12 except possibly m = 3, 11 | — (reproduced computation; complement + [4],[6] for the rest) | C27, [4], [6] |
| C3 | **Thm 1.1(c)** (= Thm 8.4). W(3,17) has a 7-ovoid (70 orbits of g of order 29) and hence an 11-ovoid; m-ovoids for every 2 ≤ m ≤ 16 except possibly m ∈ {3,5,13,15} | — (reproduced computation; complement + [4],[6]) | C29, [4], [6] |
| C4 | **Thm 1.2** (= Thm 4.2, Cor 4.3). q odd, g involution in PGSp(4,q) stabilising a non-trivial m-ovoid O: (a) case (F) ⇒ m even; (b) case (I1) ⇒ m = (q+1)/2 odd and {|ℓ∩O|,|ℓ⊥∩O|} = {0,q+1}; (c) case (I2): χ(X)+χ(X′) ≡ m (mod 2) for every X ∈ M1, and if m odd exactly one of X, X′ ∈ O and m = (q+1)/2. Hence if m odd and m ≠ (q+1)/2 the stabiliser has odd order | `inv_caseF_even`, `inv_I1_eq`, `inv_I2_congr`, `inv_I2_eq`, `inv_stab_odd` | C12, C13, C14, C7, C8, C11 |
| C5 | **Thm 1.3** (= Thm 5.1, 5.3). (a) q ≥ 3, point C: the root group E(C) of order q stabilises only the trivial m-ovoids; (b) q = p odd prime, g of order p in PGSp(4,p) stabilising a non-trivial m-ovoid ⇒ m = (p+1)/2, g = 1+N, N²=0, rank N = 2, (x,y) ↦ B(Nx,y) anisotropic on V/ker N; hence p ∤ |stabiliser| when m ≠ (p+1)/2 | `root_group_trivial`, `orderp_eq`, `orderp_type22_minus`, `cor_orderp_stab` | C16, C18, C19, C21 |
| C6 | **Thm 1.4** (= Thm 6.2, Cor 6.3). q odd, r odd prime ∤ q, g of order r stabilising a non-trivial m-ovoid: (a) r | q+1 and g fixes no point ⇒ r | m; (b) r | q−1 ⇒ m = (q+1)/2 or m ≡ 0,1,2 (mod r); if moreover g fixes two skew t.i. lines pointwise then m = (q+1)/2 | `ss_C2_dvd`, `ss_C3_dvd`, `ss_S1_congr`, `ss_S3_congr`, `ss_S2_eq`, `ss_C1_congr` | C21, C22, C23 |
| C7 | **Lemma 2.1(a).** O an m-ovoid of W(3,q), n_P = \|P⊥ ∩ O\|: n_P = m(q+1) − qχ(P) for every point P | `nP_eq` | GQ counting axioms |
| C8 | **Lemma 2.1(b).** For every hyperbolic line ℓ: \|ℓ∩O\| + \|ℓ⊥∩O\| = 2m | `hyp_line_sum` | C7, polar pairing axioms |
| C9 | **Lemma 2.1(c).** For every point P: Σ_{λ ⊂ P⊥, P∉λ} \|λ∩O\| = q(n_P − χ(P)) and Σ \|λ∩O\|(\|λ∩O\|−1) = n_P(n_P−1) − (q+1)m(m−1) | `sum_line_inter`, `sum_line_pairs` | C7 |
| C10 | **Lemma 2.2** ([11, 3.4.1], cited). q odd: W(3,q) has no 1-ovoid and no q-ovoid | — (cited; no priority claim) | [11, 3.4.1] |
| C11 | **Lemma 3.1.** H ≤ PGSp(4,q) stabilises O and a line L; F = fixed points of H on L; every other H-orbit on L has length divisible by d. If L t.i. then m ≡ \|O∩F\| (mod d); if L hyperbolic then H stabilises L⊥ and \|L∩O\| ≡ \|O∩F\| (mod d). Plus (1): 2m ≡ \|O∩F\| + \|O∩F′\| (mod d) | `fixed_line_congr`, `orbit_card_mod`, `fixed_pair_congr` | finite group action |
| C12 | **Lemma 4.1.** g an involution of PGSp(4,q) (image of A, A²=c): exactly one of (I1) c square, fixes pointwise a hyperbolic line ℓ and ℓ⊥ and no other point; (I2) c square, fixes pointwise two skew t.i. lines, no other point; (F) c non-square, fixes no point, fixed lines the q²+1 lines ⟨x,Ax⟩, at least one t.i. | — (prose; linear algebra) | — |
| C13 | **Thm 4.2(a),(b),(c)** (see C4 for the formalised clauses) | `inv_caseF_even`, `inv_I1_eq`, `inv_I2_congr`, `inv_I2_eq` | C11, C7, C8, C12 |
| C14 | **Cor 4.3.** q odd, m odd, m ≠ (q+1)/2 ⇒ stabiliser of O in PGSp(4,q) has odd order; q ≡ 3 (mod 4): no non-trivial m-ovoid is stabilised by an involution of type (I1) | `inv_stab_odd`, `odd_q_no_I1` | C13 |
| C15 | **Remark 4.4.** q = 5, m = 3 = (q+1)/2: 3-ovoids stabilised by an involution of type (I1), and by one of type (I2), exist (Table 2) | — (reproduced computation / cited table) | Table 2 |
| C16 | **Thm 5.1.** q ≥ 3 prime power, point C: if E(C) (transvections with centre C, order q) stabilises an m-ovoid O, then O is trivial. Proof identity: the difference of the two sides of the second identity of Lemma 2.1(c) is mq(q²−2q−1−m(q−3)) (ε=0) or q(q+1−m)((q−3)m+2) (ε=1) | `root_group_identity`, `root_group_trivial` | C9 |
| C17 | **Remark 5.2.** q = 2: solutions m = 1 (ε=0), m = 2 (ε=1); W(3,9) has a transvection-invariant 5-ovoid | — (prose + reproduced computation) | — |
| C18 | **Thm 5.3.** q = p odd prime, g ∈ PGSp(4,p) of order p stabilising a non-trivial m-ovoid O: g is of type (2,2)⁻, m = (p+1)/2, and O contains exactly one of u, τ(u) for every u ∈ L0. (Types (4) and (2,2)⁺: m ≡ χ(P0) mod p ⇒ m ∈ {0,1,p,p+1} ⇒ trivial) | `orderp_type4_congr`, `orderp_type22_minus` | C16, C11, C10 |
| C19 | **Cor 5.4.** p odd prime, O non-trivial m-ovoid of W(3,p), m ≠ (p+1)/2 ⇒ p ∤ \|stabiliser\| | `cor_orderp_stab` | C18, C21 |
| C20 | **Remark 5.5.** q = p^h odd, N of type (2,2): the maps 1+aN (a ∈ GF(q)) form a subgroup of order q with the same property; m = (p+1)/2 and types (2,2)⁻ occur for p ∈ {3,5,7} (Section 7) | — (prose; cf. C18) | — |
| C21 | **Prop 6.1.** q odd, r odd prime ∤ q, g ∈ PGSp(4,q) of order r: exactly one of (S1) r|q−1, fixes a hyperbolic line ℓ1 pointwise and exactly two points E1,E2 of ℓ2=ℓ1⊥; (S2) r|q−1, fixes two skew t.i. lines pointwise, no other point; (S3) r|q−1, r ≥ 5, exactly four fixed points E1,E2 on hyperbolic ℓ, E3,E4 on ℓ⊥; (C1) r|q+1, fixes ℓ1 pointwise and no point of ℓ2; (C2) r|q+1, r ≥ 5, fixes no point, fixed lines a hyperbolic line and its polar; (C3) r|q+1, fixes no point, fixed lines form a spread, at least one t.i.; (Irr) r|q²+1, fixes no point and no line | — (prose; linear algebra) | — |
| C22 | **Thm 6.2.** g, O as in Prop 6.1: (S1) χ constant f on ℓ1, χ(E1)=χ(E2)=e, m ≡ e+f (mod r); f=1 ⇒ ℓ1 ⊆ O, \|ℓ2∩O\|=2m−q−1, m ≥ (q+1)/2; f=0 ⇒ ℓ1∩O=∅, \|ℓ2∩O\|=2m, m ≤ (q+1)/2; (S2) m=(q+1)/2 and O contains exactly one of X, X⊥∩M2 for every X ∈ M1; (S3) χ(E1)=χ(E2)=e, χ(E3)=χ(E4)=f, m ≡ e+f (mod r); (C1) \|ℓ2∩O\| ≡ 0, \|ℓ1∩O\| ≡ 2m (mod r); (C2) r | m; (C3) r | m; (Irr) no condition | `ss_S1_congr`, `ss_S1_bounds`, `ss_S2_eq`, `ss_S3_congr`, `ss_C1_congr`, `ss_C2_dvd`, `ss_C3_dvd` | C11, C8, C21 |
| C23 | **Cor 6.3.** p odd prime, O non-trivial m-ovoid of W(3,p) with m odd, m ≠ (p+1)/2; a prime r dividing \|stabiliser\| in PGSp(4,p): r odd, r ≠ p, and r | p²+1, or r | p+1 (type (C1) unless r | m), or r | p−1 with m ≡ 0,1,2 (mod r) and type (S1) or (S3) | `cor_primes` | C4, C19, C22 |
| C24 | **Tables 1–3, §7.** For q ∈ {3,5,7}: for every type of element of prime order of PGSp(4,q) and every m, whether an m-ovoid stabilised by such an element exists (E example checked, * excluded by a theorem, c excluded by solver only); every type with c is a single class of subgroups; F split into F1 (q+1 fixed lines t.i.) and F2 (all q²+1); checks: Lemma 2.1 on examples, Theorems 4.2(b),(c), 5.3, 6.2(S1),(S2) on the q=5,7 examples; symbolic Theorem 5.1 identities; the two c entries of Table 3 confirmed by CaDiCaL | — (reproduced computation) | top-level scripts |
| C25 | **Prop 8.1(a)–(d).** q = 9: (a) order 5: 3-ovoids stabilised by type (C1) exist; (C2),(C3) excluded; none stabilised by groups of order 25 or 15; (b) order 41: none; (c) order 3: none for 1+N with N²=0, rank N=2, anisotropic or isotropic form; transvection search undecided after 200 s; (d) O of [2] has stabiliser of order 5 in PΓSp(4,9); at least six 3-ovoids pairwise inequivalent; each stabilised by type (C1), stabiliser order 5, meets ℓ1 in six points whose complement is not a Baer subline; hyperbolic-line counts (351,815,1330,1650), (321,885,1320,1590), (291,935,1390,1410), (306,935,1255,1650), (331,865,1310,1630), (361,755,1480,1450) | — (reproduced computation; the non-existence parts are solver output) | ext2/g9*.py, ext3/enum9*.py, classes9.py |
| C26 | **Thm 8.2 and Table 4.** The union of the 50 orbits under ⟨g⟩ (printed matrix, order 17) of the 50 points of Table 4 is a 5-ovoid of W(3,13); hence m-ovoids for all 2 ≤ m ≤ 12 except possibly 3, 11 | — (reproduced computation) | ext2/verify_prime.py, check_table_q13.py |
| C27 | **Prop 8.3(a),(b).** q = 13: (a) m=5: exists with element of order 17; none with cyclic group of order 85, the group of order 21, or the group of order 49; the 5-ovoid of Thm 8.2 has stabiliser of order 17; at least thirteen pairwise inequivalent 5-ovoids with an automorphism of order 17 (eight from local search, thirteen lists of hyperbolic-line numbers given); each representative stabiliser 17; (b) m=3: none with element of order 17, group 21, group 49; searches undecided (1000 s, 2400 s); parallel tempering no solution (240 s); stabiliser divides 105, odd, elements of order 7 type (C1) and order 3 type (S1) only | — (reproduced computation; existence/inequivalence by direct counts and nauty) | ext3/*, ext4/census13.py |
| C28 | **Thm 8.4 and Table 5.** The union of the 70 orbits under ⟨g⟩ (printed matrix, order 29) of the 70 points of Table 5 is a 7-ovoid of W(3,17); hence m-ovoids for all 2 ≤ m ≤ 16 except possibly 3,5,13,15 | — (reproduced computation) | ext3/verify_prime.py, verify.c, check_table.py |
| C29 | **Prop 8.5(a)–(c).** q = 17: (a) m=7 exists with element of order 29; none with group of order 145; Thm 8.4 example stabiliser of order 29; (b) m=3: none stabilised by element of order 29; (c) m=5: none with group of order 145; element of order 29 open (CP-SAT undecided 330 s/660 s; local search 2138 restarts; parallel tempering five runs 240–300 s, smallest costs 20,10,20,20,20); for the cyclic group of order 9 CP-SAT undecided after 75 s for m=3,5,7 | — (reproduced computation) | ext3/torus.py, ext4/census13.py, pt.c |
| C30 | **Table 6.** Non-trivial m-ovoids of W(3,q) for odd q ≤ 25: the table as printed (existence from [4] even m, [6] m=(q+1)/2, [2] q=9, Thm 8.2, Thm 8.4; non-existence Lemma 2.2, [2] Thm 1.1 for q ≡ 3 mod 4; "open" entries for q=13: 3,11; q=17: 3,5,13,15; q=19,23,25: the listed odd values) | — (table; cited + theorem) | C2, C3, C10, [4], [6], [2] |
| C31 | **Prop 8.6.** F = GF(q⁴), B(x,y) = Tr(θxy^{q²}), C cyclic of order (q²+1)/2 on the points: (i) an involution σ ∈ PGSp(4,q) maps every C-orbit to itself; (ii) an m-ovoid invariant under C has m even or m = (q+1)/2; (iii) if (q²+1)/2 = r prime, no element of order r stabilises an m-ovoid with m odd, m ≠ (q+1)/2; C-invariant m-ovoids exist exactly for even m when q ∈ {5,7,11,13,17,29} (checkC.py); q = 9: m = 5 occurs via order 41; q = 25, 29: no order 313/421 stabiliser for odd m ≠ (q+1)/2 | — (prose; checkC computation) | C13 |
| C32 | **Prop 9.1(i)–(iii).** q ≡ 1 (mod 4), E = GF(q²), the model V = E⊕E, B = T+T, ℓ1, ℓ2; H = {(x,y)↦(x,ky): k ∈ K}, |K| = (q+1)/2: (i) t.i. lines are the (q+1)² lines joining ℓ1 to ℓ2 and the q(q²−1) lines L_{α,β} = {(x, αx+βx^q)}, N(α)−N(β) = −1; (ii) H-orbits on points: q+1 on ℓ1 labelled i = log x mod q+1; two of length (q+1)/2 on ℓ2 labelled e = log y mod 2; 2(q²−1) of length (q+1)/2 labelled (i,c) = (log x mod q+1, log y − log x mod 2(q−1)); (iii) an H-invariant set (a_i, b_e, t(i,c) ∈ {0,1}) is an m-ovoid iff Σ_{c ≡ e−i (2)} t(i,c) + a_i + b_e = m for all i,e and Σ_i t(i, log(α+βζ^i) mod 2(q−1)) = m for all N(α)−N(β) = −1; ≤ 2(q+1)+2q(q−1) equations, q+3+2(q²−1) unknowns. q=9: 10×16 arrays, 172 unknowns, 164 equations, rank 91; per-row/parity counts of the six arrays | `array_row_eq`, `array_total`, `array_size_mod` (array counting); rest prose | C7 |
| C33 | **Thm 9.2 and Table 7** (= Thm 1.1(a), computer-assisted). Up to PΓSp(4,9) exactly six 3-ovoids of W(3,9) admit an automorphism of order 5, namely the six proofs of Prop 8.1(d) and Table 7; each stabiliser order 5. Proof: g type (C1); |N(H)| = 28800, induced group order 5760 on 172 labels; three cases (A1) a=6 Baer complement, (A2) a=6 not Baer, (B) a=1; stabilisers |S| = 192, 32, 288; CP-SAT enumerations 0, 6, 0 solutions in 319 s, 959 s, 165 s; second runs 481 s, 989 s, 241 s; six solutions match nauty certificates and hyperbolic-line lists | — (reproduced computation) | C32, C26, C18 |
| C34 | **Cor 9.3.** Stabiliser in PΓSp(4,9) of a 3-ovoid has order 5 (and the 3-ovoid is one of the six) or is a 3-group all of whose elements of order 3 are transvections | — (prose, + solver outputs) | C33, C25, C31, C36 |
| C35 | **Prop 9.4.** O non-trivial m-ovoid of W(3,9) invariant under a transvection with centre C: 3 ≤ m ≤ 7; if m = 3 then C ∉ O, and of the 81 hyperbolic lines through C exactly 15 are disjoint from O, 60 meet O in 3 points and 6 in 6 points; m ≠ 2 (and m ≠ 8 by complementation). Counts for m=4,5,6,7 listed in the supplement; m=5 example exists; m=3 undecided (2401 s) | `transv_count_m3`, `transv_count_m2_false`, (m=3: counts) | C9 |
| C36 | **Prop 9.5** (computer-assisted). Parallel tempering on the model of Prop 9.1 for q=9, m=3, 600 seeds: every run ends with a 3-ovoid (≈1 s); all 600 have six points on ℓ1, none on ℓ2; six hyperbolic-line lists occur 97, 91, 109, 109, 103, 91 times | — (reproduced computation) | ext4/census9.py, pt.c |
| C37 | **Cor 10.1.** q ≡ 3 (mod 4): Q(4,q) has no m-regular system w.r.t. points with m odd; Q(4,9) has a 3-regular system, Q(4,13) a 5-regular system, Q(4,17) a 7-regular system | `regular_system_of_ovoid` (translation), `no_odd_regular_system` | C2, C3, [2] Cor 2.9, [7] |
| C38 | **Cor 10.2.** O an m-ovoid of W(3,q): the generators of Q+(5,q) from the points of O and the planes P⊥ (P ∈ O) form a 2m-regular system of Q+(5,q) w.r.t. points; Q+(5,9) 6-, Q+(5,13) 10-, Q+(5,17) 14-regular system | `klein_regular_system` | C8, [7, Thm 3.3, Cor 3.7] |
| C39 | **Open problems 1–4, §11.** 3-ovoid of W(3,13); (q+1)/2−2 family; cyclotomic pattern for q ≡ −1 (mod 5); other 3-ovoids of W(3,9); elements of order p for q = p^h; transvection-invariant 3-ovoid of W(3,9) | — (open) | — |
| C40 | **§12 computations record.** Representatives, searches, checks (Lemma 2.1 on examples, symbolic Theorem 5.1 identities, Theorems 4.2/5.3/6.2 on q=5,7 examples), q=9 group model 172 variables/164 equations, q=13 order-7 model 352 variables/340 equations, q=17, local search, nauty stabilisers (6886425600 = |PΓSp(4,9)| for q=9), cyclic model, parallel tempering parameters, c1model, classify9, symsolve transvection, census13, classify_cyc; "What is not certified" list | — (reproduced computation) | supplement scripts |
| C41 | **§12 "What is not certified".** `c` entries rest on solver output (no certificate); Theorems 4.2–6.2 do not depend on any computation; Theorems 8.2, 8.4 and the 3-ovoid of [2] are certified by direct counts; non-existence statements of Propositions 8.1, 8.3, 8.5 rest on solver output; stabiliser orders on nauty; pairwise inequivalence by hyperbolic-line numbers; Thm 9.2 rests on three CP-SAT runs; Prop 8.6 and 9.1, 9.4, Cors 10.1, 10.2 do not depend on computation; Cor 9.3 rests in addition on solver output behind Prop 8.1(c) | — (meta record; must match VERIFICATION.md) | C1–C40 |
| C42 | **§12 "Literature" / priority position.** We read [4,3,9,8,5] and found no statement on odd m in W(3,q), no statement on collineations stabilising an m-ovoid of W(3,q); "we did not find a 5-ovoid of W(3,13) or a 7-ovoid of W(3,17) in the literature"; "Theorems 4.2, 5.1, 5.3 and 6.2 were not found in the sources read; they are elementary, people who have searched for m-ovoids with prescribed groups may know them, and we do not claim that they are new"; [6] not read; [7] read in arXiv version only; [1] own draft | — (claim about the literature) | C1–C41 |
| C43 | **Abstract / introduction positioning.** "the first m-ovoid with m odd and m ≠ (q+1)/2 ... was given in a companion paper"; "Here we study this case. We give a 5-ovoid of W(3,13) and a 7-ovoid of W(3,17) ... in all three examples m = (q+1)/2 − 2 and the stabiliser is cyclic of prime order 5, 17, 29"; "In W(3,13) only m = 3, 11 remain open, and in W(3,17) only m = 3, 5, 13, 15"; "We show by a complete computer enumeration that ... exactly six 3-ovoids with an automorphism of order 5"; "the examples give m-regular systems of Q(4,q) ... and 2m-regular systems of Q+(5,q) with 2m = 6, 10, 14" | — (framing claims; audit rows for the gate) | C1–C38 |

## Verdicts

Sources searched 2026-12-21 22:45–22:58Z; full log in `SCOUT.md` (arXiv API: 20 queries; OpenAlex: 16
queries; full texts read: [7] arXiv:2103.09336, [8] arXiv:2208.13023, [9] arXiv:1909.07954, 2403.11188,
2406.03043, 2409.11131; metadata only: [3], [4], [5], [6], [10]–[14], [1]; Mathlib v4.25.0 source grep).

| id | verdict | locator | consequence |
|----|---------|---------|-------------|
| C1 | `NONE-FOUND` | arXiv `all:"m-ovoids"` (18 records: no 3-ovoid of W(3,9), no enumeration with order 5); OpenAlex `"m-ovoid"` 40 records; full texts [7],[8],[9],2406.03043 no statement; companion [2] gives one 3-ovoid only | claim as computer-assisted: exactly six with an order-5 automorphism is new (subject to C42 gap) |
| C2 | `NONE-FOUND` | same searches; no 5-ovoid of W(3,13) in [9],[8],[5],[7],[4] (read/metadata); m-ovoids known for even m [4] and (q+1)/2 [6] only | claim as computer-assisted new example; cite [4],[6] for the other m |
| C3 | `NONE-FOUND` | as C2; no 7-ovoid of W(3,17) found | claim as computer-assisted new example |
| C4 | `NONE-FOUND` | full texts [7],[8],[9],2305.06285,2406.03043: no statement on involutions stabilising m-ovoids of W(3,q) (paper's own search agrees, §12); the plan follows [1] (Cameron–Liebler analogue, own draft); Lemma 4.1's involution classification is standard linear algebra | elementary; formalise; no priority claim beyond NONE-FOUND (C42) |
| C5 | `NONE-FOUND` | as C4; no root-group or order-p statement for m-ovoids in [7],[8],[9],[5] | elementary; formalise; no priority claim beyond C42 |
| C6 | `NONE-FOUND` | as C4; classification inputs (Prop 6.1, [6] for (q+1)/2-ovoids, [8] for transitive ones) are cited | elementary; formalise; no priority claim beyond C42 |
| C7 | `EXISTS-FULL` | O is an intriguing set: Bamberg–Kelly–Law–Penttila [3] (DOI 10.1016/j.jcta.2007.01.009; metadata) and Bamberg–Law–Penttila [4] (DOI 10.1007/s00493-009-2179-x); the paper says so and includes the short proof | cited (already attributed); formalise as a check |
| C8 | `EXISTS-FULL` | Bamberg–Law–Penttila [4, Theorem 4.3] (i-tight set ℓ∪ℓ⊥, quoted by the paper); same identity in the tight-set literature [3] | cited (already attributed); formalise as a check |
| C9 | `NONE-FOUND` | elementary double counting; not found verbatim in [3],[4],[7] (the weighted/tight-set identities there are different) | elementary; formalise |
| C10 | `EXISTS-FULL` | Payne–Thas [11, 3.4.1] (quoted by the paper) | cited only |
| C11 | `NONE-FOUND` | orbit-counting lemma not found as stated; same plan as [1]; standard group-action fact | elementary; formalise |
| C12 | `EXISTS-PARTIAL` | standard classification of involutions of PGSp(4,q) (linear algebra over GF(q); cf. any group-theory text; no single locator read) | prose; paper's proof |
| C13 | `NONE-FOUND` | as C4 | formalise the congruence clauses; no priority claim |
| C14 | `NONE-FOUND` | as C4 | formalise; no priority claim |
| C15 | `NONE-FOUND` | own computation (Table 2); q=5 3-ovoids are [3] | reproduced computation |
| C16 | `NONE-FOUND` | no root-group statement in [7],[8],[9],[5]; elementary proof | formalise identity and conclusion; no priority claim |
| C17 | `NONE-FOUND` | q=2 ovoids [4]; W(3,9) transvection-invariant 5-ovoid is the author's computation | prose + reproduced computation |
| C18 | `NONE-FOUND` | as C4; Jordan-type facts standard linear algebra | formalise the congruence clauses; no priority claim |
| C19 | `NONE-FOUND` | as C4 | formalise; no priority claim |
| C20 | `NONE-FOUND` | remark; cf. C18 | prose |
| C21 | `EXISTS-PARTIAL` | classification of elements of prime order of PGSp(4,q): standard linear algebra (eigenvalue multisets); no printed locator read | prose; paper's proof; formalise only the congruence consequences |
| C22 | `NONE-FOUND` | as C4 | formalise congruence clauses; no priority claim |
| C23 | `NONE-FOUND` | as C4 | formalise; no priority claim |
| C24 | `NONE-FOUND` | own computation (Tables 1–3); q=3 facts reported in [3]; solver output | reproduced computation; labels E/∗/c must match |
| C25 | `NONE-FOUND` | no q=9 order-5/41/3 data in the sources; [2] gives one 3-ovoid | reproduced computation; non-existence = solver output |
| C26 | `NONE-FOUND` | as C2; verified directly | reproduced computation |
| C27 | `NONE-FOUND` | as C2 | reproduced computation; solver output for the non-existence parts |
| C28 | `NONE-FOUND` | as C3; verified directly | reproduced computation |
| C29 | `NONE-FOUND` | as C5 | reproduced computation |
| C30 | `EXISTS-PARTIAL` | table of known values; existence even m [3],[4], (q+1)/2 [6], q=9 [2]; non-existence q ≡ 3 mod 4 [2] | summary; each cell must be attributed as printed |
| C31 | `NONE-FOUND` | the involution σ and the C-orbit argument not found in [3],[4],[7]; the (q+1)/2-ovoids' stabilisers in [6] not read (paper says so) | prose; checkC reproduced; cited overlap with C4 |
| C32 | `NONE-FOUND` | explicit model not found in [3],[4],[6],[7],[8]; related coordinate models of W(3,q) via GF(q²) are standard (Cossidente–Penttila-type constructions) | prose; formalise the array counting clauses; no priority claim for the coordinates |
| C33 | `NONE-FOUND` | as C1 | reproduced computation; solver output |
| C34 | `NONE-FOUND` | consequence of C33, C25, C31, C35 | prose |
| C35 | `NONE-FOUND` | counting argument not found; complement of [2] uses same ideas | formalise the arithmetic count for m=2,3; no priority claim |
| C36 | `NONE-FOUND` | random experiment; own | reproduced computation |
| C37 | `EXISTS-PARTIAL` | the equivalence m-ovoids of W(3,q) ↔ m-regular systems of Q(4,q) is [7, §3] (read; p. 670); absence of odd m-regular systems is [2, Cor 2.9]; the 3-,5-,7-regular systems are C2, C3, [2] | cite [7]; the new content is the three systems; formalise the translation if convenient |
| C38 | `EXISTS-PARTIAL` | lifting a regular system of Q(4,q) to Q+(5,q) is [7, Theorem 3.3(2)] (read) and [7, Corollary 3.7] (read: for q odd, Q+(5,q) has 2m-regular systems for even m only); the paper says the three systems have parameters not obtained there (2m = 6, 10, 14 ≡ 2 mod 4) | cite [7]; new content = the three parameter values; formalise the count |
| C39 | `NONE-FOUND` | open problems; no source | open problems |
| C40 | `NONE-FOUND` | author's own computation; no prior art | reproduced computation (recorded in §12) |
| C41 | `NONE-FOUND` | meta record; audit against supplement README "What is and is not certified" | keep wording; match VERIFICATION.md |
| C42 | `EXISTS-PARTIAL` | the paper's hedged positions agree with what was read: [7],[8],[9],[5] contain no odd-m or collineation result for m-ovoids of W(3,q); [6] unread (gap); [4] full text not read (metadata only) | keep hedged wording; no first-ness claims for C7, C8, C10, C12, C21, C30, C37, C38; no priority claim for Theorems 4.2–6.2 (as the paper says) |
| C43 | `EXISTS-PARTIAL` | "first 3-ovoid of W(3,9)" is the companion paper's claim ([2] NONE-FOUND); the 5-,7-ovoid and the six-class enumeration are NONE-FOUND in the sources (C1–C3); regular-system framing is [7] plus the new examples | keep the "we did not find" wording for the examples; attribute the regular-system translation to [7] |

## Gaps of this search

- Bamberg–Law–Penttila, Combinatorica 29 (2009) 1–17: full text not accessible (publisher metadata only; the
  question and Theorem 4.3 are quoted from the draft and from the Paper A gate).
- Cossidente–Culbert–Ebert–Marino, Finite Fields Appl. 14 (2008) 76–84: full text not read (metadata only); the
  paper itself says the stabilisers of the (q+1)/2-ovoids there are not compared. Could affect C10/C30/C31
  priority only (not the statements).
- Cossidente–Penttila construction papers: not reached in full text; the arXiv query `all:"Cossidente" AND
  all:"ovoid"` was rate-limited (HTTP 429) and only an OpenAlex metadata search was recorded.
- Other journals behind paywalls reached only through OpenAlex metadata ([3], [4], [6]); no zbMATH/Scopus citation
  index query; theses/conference talks searched only via arXiv/OpenAlex full text; one arXiv query
  (`all:"m-ovoids" AND all:"order p"`) returned HTTP 429 and was not retried.
- Mathlib v4.25.0 source grep on the compute host (`grep -rli 'm-ovoid|generalized quadrangle|polar space'`):
  only `PolarCoord.lean` (number-field polar coordinates, unrelated). No LeanPool/atlas-lean search this pass.

## Decision

**REFRAME.** Four rows are `EXISTS-FULL` and are already cited by the paper — C7 (intriguing set: [3],[4]),
C8 ([4, Theorem 4.3]), C10 (Payne–Thas [11, 3.4.1]). They are not claimed or formalised as new. Rows C12, C21
are `EXISTS-PARTIAL` (standard linear algebra), C30, C37, C38, C42, C43 are `EXISTS-PARTIAL` (the regular-system
equivalence and lift are [7]; the paper already attributes them), so the paper's framing is kept with no
first-ness claim for those and no priority claim for Theorems 4.2–6.2 (the paper's own hedge, row C42). The new
core to formalise is the counting/congruence content C4–C6, C9, C11, C13, C14, C16, C18, C19, C22, C23, the array
counting of C32, C35 and C37/C38 (translation and 2m-count); the computer-assisted claims (C1–C3, C15, C24–C29,
C31, C33–C36, C40, C41) are reproduced computations and stay labelled so. Formalisation may start.
