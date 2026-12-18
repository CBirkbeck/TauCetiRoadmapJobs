# Review of HopfBraidingAndDoubles (pull request #5469 at 832b11f)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 132 lines changed since `463ed3a`. The ownership paragraph asked for is now in "Scope and ownership" and agrees with QuasiHopfAlgebrasAndTwists §§4.3–4.4 on `main`; the sentences that contradicted the complete α = 3 statement are reconciled with it, and the description states the order against the other open revision. One finding remains, unchanged by this head: the complete table L₉ and the "precisely 33 groups" theorem are owned targets whose entries for the slices with five, six or seven classes outside the socle are not stated. There are two format notes, two questions for the author carried over, and three points for the human reviewers.

## R01 (P2) — The complete table L₉ and the "precisely 33" theorem are still targets whose entries are not stated for the slices with five, six or seven classes outside the socle

An implementer cannot state, let alone prove, "every finite G with k(G)≤9 is isomorphic to exactly one entry" (the subsection on the low-class-number input, lines 517–525) or that "precisely the 33 explicitly presented groups" have r ≤ 50 (lines 2049–2050), because the entries of the α = 5, 6, 7 slices are not listed. This head changes none of that: the subsection on the slice bounds still says that "Complete restricted classification statements and exact theorem/table locators from [VL85, VL86] are required inputs" (lines 650–651), the References now say that "the unstated α=5,6,7 tables have separate source-comparison obligations", and [VL85], [VL86] carry no theorem, table or page.

The displayed members do not exhaust those slices. The earlier report listed nine groups with k ≤ 9 that lie in them and appear nowhere in the README; I recomputed two of them at this head by enumeration: `S₃≀C₂` has order 72, k = 9, one minimal normal subgroup, α = 6, r = 60, and `SL₂(F₅)` has order 120, k = 9, α = 7, r = 74. (The others, as listed before: the binary octahedral group, `C₂³⋊(C₇⋊C₃)`, `C₅²⋊(C₃⋊C₄)`, `C₅²⋊SL₂(F₃)`, `C₃²⋊C₈`, `C₃²⋊SD₁₆`, `C₇²⋊SL₂(F₃)`.) All have r > 50, so the 33-group list is not in doubt; what is missing is the statement that there are no others.

The smallest change is one of two. Either state the remaining entries of L₉ (the k = 8 and k = 9 groups of the α = 5, 6, 7 slices, each with its presentation, classes and centralizers as the other subtables have them) with the theorem or table numbers of the papers that prove completeness, read at the source. Or state as this roadmap's theorems only what the text supports (the displayed groups have the stated class numbers, centralizers and ranks; the 33 with r ≤ 50 have pairwise inequivalent S; r ≤ 50 implies k ≤ 9), keep "there are no others" and the complete L₉ as a remark citing [CGR] Theorem 2 and its reference 35, and change the sentences that make them owned targets (lines 517–525, 644–652, 2043–2053 and the closing sentences of the subsections that repeat them).

## N01 — A few sentences still describe the state of the work

"remain unchanged" (line 652), "rather than completed Lean classification proofs" (line 980), "that its Lean proof is complete" (line 1134), "not tables claimed to be printed or proved in Lean" (line 1357), "or a completed Lean classification" (line 1666), and the "retains"/"are retained" closings (lines 533, 678, 851).

## N02 — Some run-together numerals remain

"whose class number is5", "order at most6", "order at most4" (line 814), "index2" (line 810), "mod4" (line 706), "two length 3-cycle classes" for "two classes of 3-cycles" (line 816).

## Questions for the author

- The text asserts that the proof of [VLsocle86] Theorem 3 on printed p. 91 has a centralizer bound that fails for an element of order 8 of M(9), and that the theorem's printed list omits that group (lines 1681–1693). On the README's side the mathematics is right (order 720 is none of 6h, 120h, 4h with h odd, nor 120, 24, 8). I could not read the article. Is the list quoted from the printed statement, is the solvable-socle part of the proof independent of the step that fails, and is a correction published?
- Were the locators into [VLsocle86] (printed pp. 87–95), [VLproperties86] (printed pp. 27–30) and [Landauer] (printed pp. 3, 50) read from the pages' own numbers? Exhaustiveness of the ten-group α = 3 statement for k = 8, 9 rests on the first two.

## Previous findings

- R01 — not repaired: lines 517–525 and 644–652 are unchanged; "the unstated α=5,6,7 tables have separate source-comparison obligations" (References). R01 above.
- R02 — repaired: "This roadmap owns the class-equation order bound and the untwisted finite-double block decomposition, simple modules, pair-function model and S/T comparison … QuasiHopfAlgebrasAndTwists §§4.3–4.4 own the extensions to a nontrivial 3-cocycle" (lines 2082–2088).
- C01 — repaired: the four places now read as the α = 3 subsection does, for example "The complete α=3 theorem above uses only the solvable-socle cases (a), (c), (d), together with the independent [VLproperties86] Corollary for S₅ and M(9)" (lines 1685–1688).
- C02 — repaired: the description says the other open revision of this README "is ordered after this PR" and rebases onto it.
- N01 — mostly repaired: the cut-off sentences now end ("These are derived proof targets."); a few state-of-work phrases remain, N01 above.
- N02 — mostly repaired: the PSL₂ and A₇ headings and sums are spaced; a handful remain, N02 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| PSL₂ and A₇ table captions and sums as re-typeset (lines 716–832) | each sum re-added | r = 5+5+5+4+3 = 22; 32; 44; 8+22+10+18 = 58; 74; 9+8+21+36 = 74; A₇ 74; (1−tau)H0 of order 12/2 = 6 | holds | none |
| Slice table (lines 634–641), rewording only | each row | β ≤ k−α−1: (5,7):1, (5,8):2, (5,9):3, (6,8):1, (6,9):2, (7,9):1 | holds | none |
| "Thus none is this model" and the α = 3 split (lines 1681–1688) | orders against 720 | 2-adic valuations 1, 3, 2 against 4; 120, 24, 8, 8 ≠ 720; α = 3 subsection uses (a), (c), (d) and the Corollary, eight plus two entries | consistent | none |
| Ownership paragraph (lines 2082–2088) | QuasiHopfAlgebrasAndTwists on `main` | §4.3 "Complete projective simples and twisted modular matrices", §4.4 with `d_j≤k^(2^(j−1))`; its needs cite §§1.1–1.2, 2.2, 3.1–3.2 here; no citation in the other direction | holds | none |
| Four displayed members, spot check | GL₂(F₃), D₂₄ enumerated | (order, k, β, α, r) = (48, 8, 1, 6, 56), (24, 9, 2, 5, 86) | holds | none |
| Complete L₉ (lines 517–525, 644–652) | S₃≀C₂, SL₂(F₅) enumerated | (72, 9, 1, 6, 60), (120, 9, 1, 7, 74); neither in the README | statement absent | R01 |

The rows of the previous review, of `463ed3a`, stand for every statement this change does not touch.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope and ownership | QuasiHopfAlgebrasAndTwists §§4.3–4.4 | yes, on main | yes | named as consumer extending to a nontrivial 3-cocycle, not as a supplier |

- Source locators checked against the text: none new; the change adds no locator. The seeded sample of Layers 0–3 lies in untouched text.
- Library declarations opened at the pin: none new; the change names none.
- Cross-roadmap citations resolved: one in the changed passages (table above).
- Record against the merge base: no layer or item removed, retitled or renumbered; the one heading reworded ("… the historical group-name comparison") is new in this pull request; `Suggested.lean` and `metadata.toml` unchanged; nothing changed outside the folder.
- Dependency check: `depcheck: 40 roadmaps, 134 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: two `sorry` warnings, nothing else.
- Pull request text against this head: the title and description agree with it (partial L₉ inputs, the ownership statement, the order against the other open revision).

Overlap check: read QuasiHopfAlgebrasAndTwists, GenericQuantumGroupTensorCategories, NonsymmetricTannakaReconstruction; the class-equation order bound and the untwisted block, simple-module and S/T model are owned here and extended to every cocycle by QuasiHopfAlgebrasAndTwists §§4.3–4.4, as the scope section now says; nothing else shared.

Source independence: changed passages only; the change rewords the roadmap's own sentences and adds no passage resting on a source, so nothing new was compared (previous review: 7 passages with 4 sources, none shared); [VLsocle86], [VLproperties86] and [Landauer] could not be read; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: The added sections compute the modular data of the Drinfeld double of a finite group and the low-rank list of Coste–Gannon–Ruelle (2000), within the double and centre theory of Etingof–Gelaki–Nikshych–Ostrik (2015); rests on the README's sources and on [CGR] §2.2 and Theorem 2 as read.

Scope: mainstream mathematics — Coste–Gannon–Ruelle, Nucl. Phys. B 581 (2000) 679–717 (journal reference on its arXiv record) states the S/T formulas and the 33-group theorem; Etingof–Gelaki–Nikshych–Ostrik, AMS 2015 (imprint read) the double; Vera López, Rend. Sem. Mat. Univ. Padova 73 (1985) and Rev. R. Acad. Cienc. 80 (1986) (journal records read) the class-number classifications.

## Not verifiable

- [VLsocle86], [VLproperties86], [Landauer]: not read (no legal copy reached in the previous review; nothing in this change depends on a new locator into them).
- [VL85], [VL86] (Israel J. Math. 51 and 56): paywalled; the README gives no locator into them (R01).
- Seven of the nine groups named in R01 were not recomputed at this head; their values are those of the previous review.

## Source issues

- none

## For the human reviewers

- Placement: about 1500 of the README's roughly 2270 lines classify finite groups with at most nine conjugacy classes, inside a roadmap on Hopf doubles. No roadmap owns that classification; whether it stays here or becomes a roadmap of its own is yours to decide.
- Licence: [VLsocle86] and [VLproperties86] are linked on a digital-library host whose status I could not classify, and [Landauer] is an unpublished 1973 thesis on its institution's repository; none of the three was read.
- Not tested: the README (lines 1681–1693) asserts an error in the published proof of [VLsocle86] Theorem 3 and an omission from its list, and builds its α = 3 statement around it; the source could not be read to confirm either.
