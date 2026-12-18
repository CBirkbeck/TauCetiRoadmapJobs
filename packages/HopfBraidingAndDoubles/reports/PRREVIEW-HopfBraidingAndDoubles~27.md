# Review of HopfBraidingAndDoubles (pull request #5469 at 832b11f)

**Verdict:** needs changes

**Summary.** An incremental re-review: the files are those the previous review read, and only the title and description were rewritten. The one finding therefore stands as it was: the complete table L₉ and the "precisely 33 groups" theorem are owned targets whose entries for the slices with five, six or seven classes outside the socle are not stated; the description itself says so. The rewritten description agrees with the head except for one sentence (one small correction); two format notes and two questions are carried over, and three points are left for the human reviewers.

## R01 (P2) — The complete table L₉ and the "precisely 33" theorem are still targets whose entries are not stated for the slices with five, six or seven classes outside the socle

An implementer cannot state, let alone prove, "every finite G with k(G)≤9 is isomorphic to exactly one entry" (the subsection on the low-class-number input, lines 517–525) or that "precisely the 33 explicitly presented groups" have r ≤ 50 (lines 2049–2050), because the entries of the α = 5, 6, 7 slices are not listed. The files are unchanged: the subsection on the slice bounds still says that "Complete restricted classification statements and exact theorem/table locators from [VL85, VL86] are required inputs" (lines 650–651), and [VL85], [VL86] carry no theorem, table or page. The description now states the same: "The full L₉ theorem and the complete α=5,6,7 tables remain owned targets here, with exact entries and primary locators still required. The Israel1985/1986 primary tables have not been obtained".

The displayed members do not exhaust those slices. Recomputed at this head by enumeration, as (order, k, β, α, r): `S₃≀C₂` gives (72, 9, 1, 6, 60) and `SL₂(F₅)` gives (120, 9, 1, 7, 74); neither is in the README. (The seven others listed in the earlier reports: the binary octahedral group, `C₂³⋊(C₇⋊C₃)`, `C₅²⋊(C₃⋊C₄)`, `C₅²⋊SL₂(F₃)`, `C₃²⋊C₈`, `C₃²⋊SD₁₆`, `C₇²⋊SL₂(F₃)`.) All have r > 50, so the 33-group list is not in doubt; what is missing is the statement that there are no others.

The smallest change is one of two. Either state the remaining entries of L₉ (the k = 8 and k = 9 groups of the α = 5, 6, 7 slices, each with its presentation, classes and centralizers as the other subtables have them) with the theorem or table numbers of the papers that prove completeness, read at the source. Or state as this roadmap's theorems only what the text supports (the displayed groups have the stated class numbers, centralizers and ranks; the 33 with r ≤ 50 have pairwise inequivalent S; r ≤ 50 implies k ≤ 9), keep "there are no others" and the complete L₉ as a remark citing [CGR] Theorem 2 and its reference 35, and change the sentences that make them owned targets (lines 517–525, 644–652, 2043–2053 and the closing sentences of the subsections that repeat them). The description declines the second ("does not replace them by a weaker verification of the 33 displayed positive examples"); then the first is what remains, and it needs the primary tables.

## C01 — The description says the state-of-work wording and the run-together numerals are removed; some remain

"Review-process narration and the noted numeral-spacing/ASCII inconsistencies are removed from the mathematical sections." At this head the mathematical sections still have "remain unchanged" (line 652), "rather than completed Lean classification proofs" (line 980), "that its Lean proof is complete" (line 1134), and "index2" (line 810), "whose class number is5", "order at most6" (line 814), "mod4" (line 706). Either remove these (N01, N02 below) or say "mostly removed".

## N01 — A few sentences still describe the state of the work

"remain unchanged" (line 652), "rather than completed Lean classification proofs" (line 980), "that its Lean proof is complete" (line 1134), "not tables claimed to be printed or proved in Lean" (line 1357), "or a completed Lean classification" (line 1666), and the "retains"/"are retained" closings (lines 533, 678, 851).

## N02 — Some run-together numerals remain

"whose class number is5", "order at most6", "order at most4" (line 814), "index2" (line 810), "mod4" (line 706), "two length 3-cycle classes" for "two classes of 3-cycles" (line 816).

## Questions for the author

- The text asserts that the proof of [VLsocle86] Theorem 3 on printed p. 91 has a centralizer bound that fails for an element of order 8 of M(9), and that the theorem's printed list omits that group (lines 1681–1693). On the README's side the mathematics is right (order 720 is none of the listed orders). I could not read the article: only its bibliographic record is readable to me. Is the list quoted from the printed statement, is the solvable-socle part of the proof independent of the step that fails, and is a correction published?
- Were the locators into [VLsocle86] (printed pp. 87–95), [VLproperties86] (printed pp. 27–30) and [Landauer] (printed pp. 3, 50), which the description now repeats ("printed p. 90 with proof pp. 91–92", "printed pp. 29–30"), read from the pages' own numbers? Exhaustiveness of the ten-group α = 3 statement for k = 8, 9 rests on the first two.

## Previous findings

- R01 — not repaired: lines 517–525 and 644–652 are unchanged; the description: "The full L₉ theorem and the complete α=5,6,7 tables remain owned targets here, with exact entries and primary locators still required." R01 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Description: the four members' (k, α, r) "(8,6,56), (8,6,58), (9,5,64), (9,5,86)" | C₂³⋊C₇ on F₈ and S₃×S₃ enumerated; GL₂(F₃) table re-added | (order, k, β, α, r) = (56, 8, 1, 6, 58), (36, 9, 2, 5, 64); GL₂(F₃): 2·8+2·6+4+3·8 = 56, sizes 2+16+12+18 = 48 | holds; all r > 50 | none |
| Complete L₉ (lines 517–525, 644–652) | S₃≀C₂, SL₂(F₅) enumerated | (72, 9, 1, 6, 60), (120, 9, 1, 7, 74); neither in the README | statement absent | R01 |
| Description: "ten explicitly defined groups", eight solvable-socle plus S₅ and M(9) | table at lines 1305–1316 counted | 10 rows; r ≤ 50 for 6 of them (22, 36, 21, 39, 22, 22); eight named in the solvable branch (lines 1324–1325), two in the other | agrees with the head | none |
| Description: Mathlib simplicity suppliers | both opened at the pin | `Matrix.ProjectiveSpecialLinearGroup.rank_two_simple (hF : 4 ≤ Nat.card F)`; `alternatingGroup.isSimpleGroup (hα : 5 ≤ Nat.card α)`; q = 5,…,13 ≥ 4, n = 5, 6, 7 ≥ 5 | exist with the stated hypotheses | none |
| Description: ownership and supply direction | QuasiHopfAlgebrasAndTwists on `main` | §4.3 and §4.4 exist; their needs cite §§1.1–1.2, 2.2, 3.1–3.2 here; README lines 2082–2088 say the same, with the order of T and the SL₂(ℤ/mℤ) factorization | holds | none |

The rows of the previous reviews stand for every other statement, as in the previous review, of `832b11f`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope and ownership (repeated in the description) | QuasiHopfAlgebrasAndTwists §§4.3–4.4 | yes, on main | yes | named as consumer extending to a nontrivial 3-cocycle, not as a supplier |

- Source locators checked against the text: none; the description adds no locator the README lacks, and [VLsocle86], [VLproperties86] remain unread (below).
- Library declarations opened at the pin: 2 (`Mathlib/LinearAlgebra/Projectivization/PSL/PSL2.lean`, `Mathlib/GroupTheory/SpecificGroups/Alternating/Simple.lean`); Tau Ceti `card_irreducibleCharacters` found in use at the pin.
- Cross-roadmap citations resolved: one (table above).
- Record against the merge base: no layer or item removed, retitled or renumbered; 48 headings added; `Suggested.lean` and `metadata.toml` unchanged; nothing changed outside the folder.
- Dependency check: `depcheck: 41 roadmaps, 136 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: two `sorry` warnings, nothing else.
- Pull request text against this head: title and description agree with it (README only; partial L₉ inputs; the ten-group α = 3 statement; the four members; the ownership statement; the other open revision of this README ordered after this one, whose head conflicts with this one), except the sentence of C01.

Overlap check: read QuasiHopfAlgebrasAndTwists, GenericQuantumGroupTensorCategories, NonsymmetricTannakaReconstruction; the class-equation order bound and the untwisted block, simple-module and S/T model are owned here and extended to every cocycle by QuasiHopfAlgebrasAndTwists §§4.3–4.4, as the scope section says; nothing else shared.

Source independence: changed passages only; the folder is unchanged and the description is the author's own account with no passage resting on a source, so nothing new was compared (earlier review: 7 passages with 4 sources, none shared); [VLsocle86], [VLproperties86] and [Landauer] could not be read; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: The added sections compute the modular data of the Drinfeld double of a finite group and the low-rank list of Coste–Gannon–Ruelle (2000), within the double and centre theory of Etingof–Gelaki–Nikshych–Ostrik (2015); rests on the README's sources and on [CGR] §2.2 and Theorem 2 as read.

Scope: mainstream mathematics — Coste–Gannon–Ruelle, Nucl. Phys. B 581 (2000) 679–717 (journal reference on its arXiv record) states the S/T formulas and the 33-group theorem; Etingof–Gelaki–Nikshych–Ostrik, AMS 2015 (imprint read) the double; Vera López, Rend. Sem. Mat. Univ. Padova 73 (1985) and Rev. R. Acad. Cienc. 80 (1986) (journal records read) the class-number classifications.

## Not verifiable

- [VLsocle86], [VLproperties86]: only the bibliographic records (volume 80 (1–2), pp. 87–95 and 27–30) are readable; the linked article files are on a host whose status I could not classify, so the theorem and page locators were not checked.
- [Landauer]: not read.
- [VL85], [VL86] (Israel J. Math. 51 and 56): paywalled; the README gives no locator into them (R01).
- Seven of the nine groups named in R01 were not recomputed at this head; their values are those of the earlier reviews.

## Source issues

- none

## For the human reviewers

- Placement: about 1500 of the README's roughly 2270 lines classify finite groups with at most nine conjugacy classes, inside a roadmap on Hopf doubles. No roadmap owns that classification; whether it stays here or becomes a roadmap of its own is yours to decide.
- Licence: [VLsocle86] and [VLproperties86] are linked on a digital-library host whose status I could not classify, and [Landauer] is an unpublished 1973 thesis on its institution's repository; none of the three was read.
- Not tested: the README (lines 1681–1693) asserts an error in the published proof of [VLsocle86] Theorem 3 and an omission from its list, and builds its α = 3 statement around it; the source could not be read to confirm either.
- R01: the description says the primary tables of [VL85], [VL86] "have not been obtained" and keeps the complete L₉ as an owned target without its entries; whether the roadmap may merge so is yours to decide.
