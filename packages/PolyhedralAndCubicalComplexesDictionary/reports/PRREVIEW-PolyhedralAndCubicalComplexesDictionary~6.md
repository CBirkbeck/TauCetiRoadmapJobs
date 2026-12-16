# Review of PolyhedralAndCubicalComplexesDictionary (pull request #6414 at 85c139b)

**Verdict:** accepted

**Summary.** Accepted: the one change since the previous review adds Leary's Appendix A as the locator for strings and their infimum in 2.2, and that text, read at the locator, defines both on the complexes the sentence names. No finding, no small correction and no format note remains; the title and description still describe the head. Four facts are left for the human reviewers.

## Previous findings

The previous review, of `f79c257`, had no finding. Its one remark:

- N01 (locator for strings in 2.2) — repaired: line 276 now reads "Lea13, Appendix A, p. 23, where strings and this infimum are defined on connected strict cube complexes and connected strict complexes of all-right spherical simplices; LR24, §2.1.4, p. 14, …". Lea13 lines 1032–1038 (printed page 23 of 34) define strings and the infimum there.

## Verified sound

| target | README states | computed here, or read in the source | agrees |
|---|---|---|---|
| 2.2 string pseudometric (changed locator) | d_K = infimum of string lengths, ∞ with no string; strings use points a_i, b_i of cells with p a_i = x_(i−1), p b_i = x_i | `[0,1]`: string 0, ½, 1 has length 1 = d(0,1). Two 0-cells: no string, d = ∞. One edge with ends glued: d(0.1, 0.9) = min(0.8, 0.1 + 0.1) = 0.2 | yes |
| 2.2 locator Lea13, Appendix A, p. 23 | strings and the infimum defined on connected strict cube complexes and all-right spherical simplicial complexes | Lea13 lines 1029–1038: unit cubes and all-right simplices; distance = infimum of sums over sequences with consecutive points in one cell, called strings; complexes connected, taken from Bridson–Haefliger I.7.40 | yes |
| 2.2 locator LR24, §2.1.4, p. 14 (kept, now second) | "where K is given this intrinsic pseudometric" | LR24 lines 638–641: cell metrics glued to a metric on an M_κ-cell complex, complete geodesic for finitely many shapes | yes |
| 7.3 `ell2Dist_le_ell1Dist`, `ell1Dist_le_sqrt_mul_ell2Dist` (cited by the description) | d₂ ≤ d₁ ≤ √n·d₂ for n ≥ 1, dimension ≤ n | opposite corners of `[0,1]²`: √2 ≤ 2 = √2·√2; n = 0 with two 0-cubes would give ⊤ ≤ 0, excluded by 1 ≤ n | yes |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `f79c257`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | (no other roadmap: its *Needs:* line names 2.1, 1.1, 1.2, Mathlib and Tau Ceti only) | — | — | Tau Ceti `TauCeti.IsLengthSpace` and `TauCeti.IsLengthSpace.of_exists_eVariationOn_lt` are in `TauCeti/Topology/MetricSpace/Length.lean` at the pin; Mathlib `eVariationOn` in `Mathlib/Topology/EMetricSpace/BoundedVariation.lean` |

- Changed passages: 6 lines of the README, all in the parenthesis of 2.2 (line 276–279); no statement, no *Needs:* item and no Lean declaration changed.
- Source locators checked against the text: 2 (Lea13 Appendix A, p. 23, with the printed page read from the running head; LR24 §2.1.4).
- Library declarations opened at the pin: 3 (above).
- Title and description read against the head: 0 sentences contradicted, 0 changes unstated (still 4 theorems and 22 definitions; outside the folder only `TauCetiRoadmap/AlgebraicTopology/README.md`, 66 added lines).
- Elaboration: `Suggested.lean` elaborates with four `sorry` warnings (lines 226, 231, 237, 254) and nothing else.
- Dependency check: `depcheck: 36 roadmaps, 142 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed.
- Overlaps: no other open pull request changes this roadmap; no cited id is dropped or defined only by an open revision.

Overlap check: read LengthSpacesAndPointedLimitsDictionary, CoarseGeometryOfGroupsDictionary, GraphsOfSpaces, FreeGroupsAndLimitGroups, FinitenessAndDualityOfGroups; nothing shared (as in the previous review; the lists of closest roadmaps are unchanged).

Source independence: changed passages only: 1 passage compared with 2 sources (Lea13, LR24), none shared (the added clause describes the source's setting in the roadmap's own terms); the earlier result stands (largest share HW08, 20 of 93 locators, now of 94; contents compared with HW08: independent).

Research link: the layers supply the vocabulary in which Lafont–Ruffoni (2024) state special cubulation of strict hyperbolization, Munro (2025) property FW_n for random groups, Linton (2025) and Louder–Wilton (2024) one-relator results, and Marques–Neves (2017) and Zhou (2020) min–max sweepouts; README Downstream consumers table, with LR24, Mun25, Lin25, LW24 and Zho20 opened at the locators.

## Not verifiable

- [bridson-haefliger] (Definition I.7.37, Example I.7.40, Theorems I.7.50 and II.5.20): no readable copy; cited only in remarks, through LR24, Lea13 and HW08.
- [HW08]: checked in an earlier review against the authors' corrected preprint, whose numbering the README declares, not against the journal pagination.
- The seeded sample outside 2.2 was not opened again in this round: those passages are unchanged since the review that checked 50 locators.

## Source issues

- none

## For the human reviewers

- The README cites LengthSpacesAndPointedLimitsDictionary 2.1, 3.1, 4.1 and 4.2, which exist only in the open pull request #6314; it must merge first, as the description's merge order says.
- `TauCetiRoadmap/PolyhedralAndCubicalComplexesDictionary/Suggested.lean` states two of the five headlines (cubical metrics, FW descent); its docstring gives the missing carriers for the other three (model spaces for κ ≠ 0; the Salvetti complex as a term).
- Bridson–Haefliger's book was not read (no legal copy); the README uses it only for remarks, through LR24, Lea13 and HW08.
- HW08 is cited by the numbering of the authors' corrected preprint, read from a page of one of its authors; the journal's pagination was not compared.
