# SCOUT — prior-art search for PaperMOvoidB (m-ovoids of W(3,q) with m odd, q ≡ 1 mod 4: examples, q = 9 classification, collineations)

Search date 2026-12-21, 22:45–22:58Z. Draft audited: `m-ovoids-paper-B-odd-m-examples.pdf`
(Draft 20 December 2026, 24 pp; text `B.txt`). Companion: Paper A (`AFM/PaperMOvoidA`, same supplement).

## Sources actually searched

1. **arXiv API** (`export.arxiv.org/api/query`, script `scout/arxiv_search.py`, raw log `scout/arxiv_search.log`):
   `all:"m-ovoids"` (18 records, full title listing); `all:"m-ovoids" AND all:"symplectic"` (4);
   `AND all:"collineation"` (0); `AND all:"automorphism"` (2); `AND all:"regular system"` (1); `AND all:"W(3,9)"`
   (0); `AND all:"W(3,13)"` (0); `AND all:"W(3,17)"` (0); `AND all:"tight sets"` (2); `all:"regular systems" AND
   all:"polar spaces"` (3); `all:"regular system" AND all:"Klein quadric"` (0); `all:"m-ovoid" AND
   all:"transvection"` (0); `AND all:"involution"` (0); `all:"hemisystems" AND all:"Q(4,"` (0); `all:"intriguing
   sets" AND all:"stabilis"` (0); `all:"m-ovoids" AND all:"Cossidente"` (1); `AND all:"Penttila"` (1);
   `all:"ovoids" AND all:"W(3,q)"` (3); `AND all:"cyclic group"` (0); `AND all:"semisimple"` (0); one query
   (`all:"m-ovoids" AND all:"order p"`) returned HTTP 429 and was not retried.
2. **OpenAlex API** (`scout/oa_search.py`, `scout/oa_search.log`): 16 searches: `m-ovoid W(3,q)`, `m-ovoids of
   W3(q)`, `m-ovoids generalised quadrangle odd q`, `collineations stabilising m-ovoid`, `regular systems finite
   classical polar spaces`, `tight sets and m-ovoids of finite polar spaces`, `tight sets and m-ovoids of
   generalised quadrangles`, `m-ovoids W(3,13)`, `m-ovoids W(3,17)`, `3-ovoids symplectic quadrangle`,
   `hemisystems symplectic quadrangle`, `m-ovoids automorphism group polar space`, `ovoids Q(4,q) regular
   system`, `m-ovoids W(3,9)`, `partial m-ovoids symplectic`, `intriguing sets polar spaces`. Metadata for the
   journal papers; DOIs recorded: [3] 10.1016/j.jcta.2007.01.009, [4] 10.1007/s00493-009-2179-x, [6]
   10.1016/j.ffa.2006.04.001, [7] 10.1016/j.ejc.2021.103439, [9] 10.1016/j.jcta.2020.105279, [8]
   10.1007/s11425-021-2060-3, [5] (arXiv:2305.06285 searched through arXiv).
3. **Full text read (pdftotext, downloaded to `scout/` and grepped for W(3,9)/W(3,13)/W(3,17), 3-/5-/7-ovoid,
   stabiliser, collineation, transvection, involution)**: [7] arXiv:2103.09336 (Cossidente–Marino–Pavese–
   Smaldore, *On regular systems of finite classical polar spaces*: Theorem 3.3 and Corollary 3.7 read on p. 8–9;
   the equivalence m-ovoids of W(3,q) ↔ m-regular systems of Q(4,q) noted on p. 10); [8] arXiv:2208.13023
   (Feng–Li–Tao: classification of transitive m-ovoids with irreducible stabiliser; no odd-m existence in
   W(3,q), no collineation stabiliser results); [9] arXiv:1909.07954 (Feng–Wang–Xiang; no odd-m statement);
   arXiv:2403.11188 (survey, designs in polar spaces: no such statement); arXiv:2406.03043 (partial m-ovoids;
   no such statement); arXiv:2409.11131 (thesis-style text on polar spaces: no such statement).
4. **Metadata only / quoted from the draft**: [4] Bamberg–Law–Penttila 2009 (question, Theorem 4.3),
   [3] Bamberg–Kelly–Law–Penttila 2007, [6] Cossidente–Culbert–Ebert–Marino 2008 (the paper itself says [6]
   was not read), [10] nauty (McKay–Piperno), [11] Payne–Thas, [12] Qvist, [13] Segre, [14] Thas.
5. **Mathlib v4.25.0 source on the compute host** (grep for `m-ovoid|generalized quadrangle|generalised
   quadrangle|polar space` over `Mathlib/`): only `NumberTheory/NumberField/CanonicalEmbedding/PolarCoord.lean`
   (polar coordinates in a number field), unrelated. No formalisation of m-ovoids, generalized quadrangles or
   their collineations found.
6. **Companion paper A** (`AFM/PaperMOvoidA/GATE.md`, `SCOUT.md`) and the own draft [1] (Collineations of
   Cameron–Liebler line classes, December 2026): the paper's plan follows [1] (same question for CL line classes);
   the supplement README and `paper/NUMBERING.md` were read for the number mapping.

## What the paper itself says about the literature (read, not copied blind)

- [4] contains the question about 3-ovoids of W(3,q), q > 5, and no statement about collineations stabilising an
  m-ovoid; its computer results concern Q(4,q) (quoted in the draft §12; full text not accessed here).
- [3] reports that the only m-ovoids of W(3,3) are 2-ovoids (matches Table 1).
- [9], [8], [5]: no result on odd m in W(3,q); the bounds of [5] are for rank > 2. Checked in the full texts read
  (grep for W(3, q), odd, stabiliser).
- [6]: existence of (q+1)/2-ovoids and their stabilisers; not read (as the paper says).
- [7]: m-regular systems of Q(4,q) ↔ m-ovoids of W(3,q); Theorem 3.3(2) lifts an m-regular system of Q(2d,q)
  to a 2m-regular system of Q+(2d+1,q); Corollary 3.7: for q odd, Q+(5,q) has a 2m-regular system w.r.t. points
  for all even m, 1 ≤ m ≤ q+1 (read). The three systems 2m = 6, 10, 14 (≡ 2 mod 4) are not covered.

## What was NOT found

- No 5-ovoid of W(3,13) and no 7-ovoid of W(3,17) for any q in the sources searched; no 3-ovoid of W(3,9) other
  than the one of the companion paper [2].
- No enumeration of 3-ovoids of W(3,9) with an automorphism of order 5; no array model for the group of order
  (q+1)/2 fixing a hyperbolic line pointwise as in Proposition 9.1.
- No statement on involutions, root groups, elements of order p, or semisimple elements of odd prime order
  stabilising an m-ovoid of W(3,q) (the paper says its Theorems 4.2, 5.1, 5.3, 6.2 were not found either).

## Gaps

[4] full text not accessed (metadata only); [6] not read (the stabilisers of the (q+1)/2-ovoids could be
compared); the Cossidente–Penttila construction papers were not reached in full text (one arXiv query
rate-limited); no citation-index (zbMATH/Scopus) search; theses/conference talks only via arXiv/OpenAlex.
These gaps bear on priority wording for the collar-element theorems (which the paper already does not claim as
new) and on [6]'s stabiliser statements for m = (q+1)/2; they do not affect the novelty of the explicit
examples, the q = 9 enumeration or the model of Proposition 9.1.
