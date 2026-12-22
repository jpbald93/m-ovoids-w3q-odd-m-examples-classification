# Layer 15 — claim by claim against the literature (from the gate)

The gate is `GATE.md` (decision `REFRAME`; 43 frozen claim rows C1–C43, frozen 2026-12-21; searches
22:45–22:58Z; evidence log `SCOUT.md`; full texts read: [7] arXiv:2103.09336, [8] arXiv:2208.13023, [9]
arXiv:1909.07954, 2403.11188, 2406.03043, 2409.11131; metadata only: [3], [4], [5], [6], [10]–[14],
[1]). The verdict table marks three `EXISTS-FULL` rows (C7, C8, C10) and seven `EXISTS-PARTIAL` rows
(C12, C21, C30, C37, C38, C42, C43) — the decision paragraph says "four" and names those three; the
count of the table is three. (Bookkeeping note on the gate record only; the paper quotes no counts.)
This layer carries the gate's verdicts into every claim of the final text, in printed order.

| statement / claim of the paper | gate id and verdict | what the paper may say, and says |
|---|---|---|
| Theorem 1.1(a) (= Theorem 9.2): six 3-ovoids of W(3,9) with an order-5 automorphism | C1 `NONE-FOUND` (arXiv `all:"m-ovoids"` 18 records, OpenAlex `"m-ovoid"` 40; no enumeration with order 5; companion [2] gives one 3-ovoid only); C33 `NONE-FOUND` | claimed as a complete computer enumeration (solver output for completeness); labelled computer-assisted; "we did not find ... in the literature". |
| Theorem 1.1(b) (= Theorem 8.2): 5-ovoid of W(3,13) | C2 `NONE-FOUND` (no 5-ovoid of W(3,13) in [9],[8],[5],[7],[4]; m-ovoids known only for even m [4] and (q+1)/2 [6]) | claimed as a computer-assisted new example; cites [4], [6] for the other m; §13/§14 call it reproduced computation; "We did not find a 5-ovoid of W(3,13) ... in the literature". |
| Theorem 1.1(c) (= Theorem 8.4): 7-ovoid of W(3,17) | C3 `NONE-FOUND` (as C2) | claimed as computer-assisted new example; same wording. |
| Theorem 1.2(a)–(c) (involutions) | C4 `NONE-FOUND` (full texts [7],[8],[9], 2305.06285, 2406.03043: no statement on involutions stabilising m-ovoids; the plan follows [1], the author's own CL analogue); C12 `EXISTS-PARTIAL` (standard classification of involutions of PGSp(4,q), linear algebra); C13 `NONE-FOUND`; C14 `NONE-FOUND` | the paper's own hedge (§12/§14): Theorems 4.2, 5.1, 5.3, 6.2 "were not found in the sources read; they are elementary, people who have searched ... may know them, and we do not claim that they are new". |
| Theorem 1.3(a) (= Theorem 5.1), (b) (= Theorem 5.3) | C5 `NONE-FOUND` (no root-group or order-p statement for m-ovoids in [7],[8],[9],[5]); C16, C18, C19 `NONE-FOUND` (as C4) | same hedge; labelled Lean (identities and arithmetic) + prose; no priority claim beyond C42. |
| Theorem 1.4(a),(b) (= Theorem 6.2 clauses) | C6 `NONE-FOUND` (as C4); C21 `EXISTS-PARTIAL` (classification of elements of prime order of PGSp(4,q): standard linear algebra); C22, C23 `NONE-FOUND` | same hedge; Proposition 6.1 is prose linear algebra; the congruence clauses are Lean/prose as labelled; no priority claim. |
| Lemma 2.1(a),(b) | C7 `EXISTS-FULL`: O is an intriguing set (Bamberg–Kelly–Law–Penttila [3]; Bamberg–Law–Penttila [4]); C8 `EXISTS-FULL`: [4, Theorem 4.3] (i-tight set ℓ∪ℓ⊥) | the paper says "Parts (a) and (b) are known" and cites [4, Theorem 4.3] and the intriguing-set notion; short proofs included; no novelty. |
| Lemma 2.1(c) | C9 `NONE-FOUND` (elementary double counting; not found verbatim in [3],[4],[7]) | proved in prose; no first-ness beyond not-found. |
| Lemma 2.2 | C10 `EXISTS-FULL`: Payne–Thas [11, 3.4.1] | cited with proof recalled; no novelty. |
| Lemma 3.1 and formula (1) | C11 `NONE-FOUND` (orbit-counting lemma not found as stated; standard group-action fact) | proved in prose / Lean prime-order form; no first-ness beyond not-found. |
| Lemma 4.1 | C12 `EXISTS-PARTIAL`: standard classification of involutions of PGSp(4,q) | prose, no locator read; labelled prose; no priority claim. |
| Corollary 4.3, Remark 4.4 | C14 `NONE-FOUND`; C15 `NONE-FOUND` (own computation Table 2; q=5 3-ovoids [3]) | Cor. 4.3 follows from the partially formalised Theorem 4.2; Remark 4.4 solver output, not re-run. |
| Remark 5.2 | C17 `NONE-FOUND` (q=2 ovoids [4]; W(3,9) transvection-invariant 5-ovoid is the author's computation) | prose + computation; labelled. |
| Remark 5.5, Corollary 5.4 | C18, C19, C20 `NONE-FOUND` (as C4; Jordan-type facts standard linear algebra) | prose; the existence clause is solver output; labelled. |
| Proposition 6.1, Corollary 6.3 | C21 `EXISTS-PARTIAL` (standard linear algebra); C22, C23 `NONE-FOUND`; C34 `NONE-FOUND` (consequence of C33, C25, C31, C35) | prose; no priority claim beyond not-found. |
| Tables 1–3 (q = 3, 5, 7) | C24 `NONE-FOUND` (own computation; q=3 facts reported in [3]; solver output; labels E/∗/c must match) | solver output labels kept; Table 3 c-cells confirmed by a CaDiCaL re-run (stated). |
| Proposition 8.1 (q = 9), Theorem 9.2, Corollary 9.3 | C25 `NONE-FOUND` (no q=9 order-5/41/3 data in the sources; [2] gives one 3-ovoid); C33 `NONE-FOUND` (as C1); C34 `NONE-FOUND` | (a)-(c) solver output; (d) solver output + nauty; Theorem 9.2 solver output for completeness; Corollary 9.3 prose conditional on it; labels as printed. |
| Theorem 8.2, Theorem 8.4 (and Propositions 8.3, 8.5) | C26, C27, C28, C29 `NONE-FOUND` (as C2/C3/C5; direct verification) | Theorems 8.2, 8.4 reproduced computation (direct counts); Propositions 8.3, 8.5 solver output; no first-ness beyond "did not find in the literature". |
| Table 6 and §8.4 summary | C30 `EXISTS-PARTIAL`: table of known values; existence even m [3],[4], (q+1)/2 [6], q=9 [2], q=13/17 Theorems 8.2/8.4; non-existence q ≡ 3 mod 4 [2] | each cell attributed as printed in the caption; the summary is a table of records, not a claim. |
| Proposition 8.6 (cyclic group C) | C31 `NONE-FOUND` (the involution σ and the C-orbit argument not found in [3],[4],[7]; the (q+1)/2-ovoid stabilisers in [6] not read) | prose, `checkC.py` reproduced (not re-run); §14/§12 say "we could not read [6]" and the comparison is only through the draft's statement. |
| Proposition 9.1, Table 7 | C32 `NONE-FOUND` (explicit model not found in [3],[4],[6],[7],[8]; related coordinate models of W(3,q) are standard) | prose model + Lean counting clauses; Table 7 reproduced computation; no priority claim beyond not-found. |
| Proposition 9.4 | C35 `NONE-FOUND` (counting argument not found; complement of [2] uses same ideas) | prose counting; arithmetic cases explicit computation; no priority claim. |
| Proposition 9.5 | C36 `NONE-FOUND` (random experiment; own) | random experiment reported; the replay (598 of 600) is reported separately in §13 and does not bear on Theorem 9.2. |
| Corollary 10.1 | C37 `EXISTS-PARTIAL`: m-ovoids ↔ m-regular systems of Q(4,q) is [7, §3]; absence of odd m-regular systems is [2, Cor 2.9]; the 3-, 5-, 7-regular systems are C2, C3, [2] | cited [2, Cor 2.9, Thm 3.3] and [7]; no novelty. |
| Corollary 10.2 | C38 `EXISTS-PARTIAL`: lift of a regular system of Q(4,q) to Q+(5,q) is [7, Theorem 3.3(2)] and [7, Corollary 3.7]; the three systems 2m = 6, 10, 14 | cites [7, Theorem 3.3(2)] and [7] for the equivalence/lift; the count identity is Lean (`klein_regular`). |
| §11 open problems | C39 `NONE-FOUND` (open; no source) | stated as open. |
| §12 computations record and "What is not certified" | C40, C41 `NONE-FOUND` (author's computation; meta record; audit against supplement README) | reproducing record; the wording matches `VERIFICATION.md` (solver output without certificates; Theorems 8.2/8.4 certified by direct counts; Theorem 4.2–6.2 independent of computation). |
| §12 "Literature" / §14 Prior art paragraph | C42 `EXISTS-PARTIAL`: [7],[8],[9],[5] contain no odd-m or collineation result for m-ovoids of W(3,q); [6] unread; [4] metadata only; keep the hedges | the paper's paragraph says exactly this and lists the gaps; no first-ness for Theorems 4.2–6.2; "we do not claim that they are new". |
| Abstract / introduction positioning ("first m-ovoid with m odd and m ≠ (q+1)/2 ... was given in a companion paper"; the 5-, 7-ovoid; six-class enumeration; regular-system framing) | C43 `EXISTS-PARTIAL`: the "first 3-ovoid of W(3,9)" is the companion paper's claim ([2] NONE-FOUND); the 5-, 7-ovoid and the six-class enumeration are `NONE-FOUND` (C1–C3); the regular-system framing is [7] plus the new statements | the paper attributes the 3-ovoid of W(3,9) to [2] throughout and says "known to us"; the 5-, 7-ovoid and the enumeration are presented as what the paper gives; the Q(4,q)/Q+(5,q) framing cites [7] and [2]. Matches the gate. |

What the paper may claim (gate decision `REFRAME`): the new core C4–C6, C9, C11, C13, C14, C16, C18,
C19, C22, C23, the array counting of C32, C35 and C37/C38 (translation and 2m-count), and the
computer-assisted claims C1–C3, C15, C24–C29, C31, C33–C36, C40, C41 labelled reproduced computation or
solver output; the `EXISTS-FULL` rows ([3], [4], Payne–Thas [11]) and `EXISTS-PARTIAL` rows ([7]
equivalences/lift, standard linear algebra, priority rows) cited with no first-ness; no priority claim
for Theorems 4.2–6.2. The paper's §12 "Literature" and §14 say exactly this.

Searches actually run (recorded in `GATE.md`/`SCOUT.md`): arXiv API 20 queries (`all:"m-ovoids"`, etc.),
OpenAlex 16 queries; full texts read [7] arXiv:2103.09336, [8] arXiv:2208.13023, [9] arXiv:1909.07954,
2403.11188, 2406.03043, 2409.11131; metadata only [3], [4], [5], [6], [10]–[14], [1]; Mathlib v4.25.0
source grep (only unrelated `PolarCoord.lean`).

Coverage limits (repeated from the gate): Bamberg–Law–Penttila [4] full text not accessible (metadata
only; the question and Theorem 4.3 quoted from the draft and Paper A's gate); Cossidente–Culbert–Ebert–
Marino [6] not read (stabilisers of (q+1)/2-ovoids not compared); Cossidente–Penttila construction
papers not reached in full text (one arXiv query rate-limited HTTP 429); [3] metadata only; no
zbMATH/Scopus citation-index query; theses/conference talks searched only via arXiv/OpenAlex full text;
one arXiv query (`all:"m-ovoids" AND all:"order p"`) returned HTTP 429 and was not retried; no
LeanPool/atlas-lean search this pass.
