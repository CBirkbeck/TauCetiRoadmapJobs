# Review of PolyhedralAndCubicalComplexesDictionary (pull request #6414 at f79c257)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the review that accepted it at this head, and this round read the pull request's title and description against the head and found no sentence the head contradicts and no change left unstated. The two earlier corrections to the description are repaired. One format note is carried, not blocking. Four facts are left for the human reviewers.

## N01 — The locator given for strings in 2.2 does not define them

In 2.2 (line 276) the definition of strings and of their infimum is followed by "LR24, §2.1.4, p. 14, where K is given this intrinsic pseudometric". That paragraph of LR24 (LR24 line 638) says only that the cell metrics glue to a complete geodesic metric when there are finitely many shapes; it has no strings. Lea13, Appendix A, p. 23 (Lea13 line 1033), which 2.2 cites two paragraphs later, defines strings and the pseudometric in these terms; adding it to the parenthesis would give a locator for the definition itself.

## Previous findings

The previous review, of `f79c257`, had no finding. Its other remarks:

- C01 (the description said `Suggested.lean` declares nothing) — repaired: the description now reads "`Suggested.lean` states four theorems and the twenty-two definitions they need", and the head has exactly those 26 declarations.
- C02 (the description reported a rename in AlgebraicTopology's `Suggested.lean`) — repaired: the description now reads "a new section, §1.7, at the end of its Layer 1, cited from this roadmap; nothing else in that folder changes".
- N01 (locator for strings in 2.2) — not repaired: line 276 still cites LR24, §2.1.4, p. 14 alone; written again above as N01.

## Verified sound

| target | README, Lean or description states | computed here | agrees |
|---|---|---|---|
| 7.3 `ell2Dist_le_ell1Dist`, `ell1Dist_le_sqrt_mul_ell2Dist` (cited by the description: "d₂ ≤ d₁ ≤ √n·d₂ in dimension at most n, for n ≥ 1") | d₂ ≤ d₁; d₁ ≤ √n·d₂ under `1 ≤ n`, `X.dimension ≤ n` | `[0,1]`: 1 ≤ 1 ≤ 1. Opposite corners of `[0,1]²`: √2 ≤ 2 = √2·√2. n = 0, two 0-cubes: ⊤ ≤ 0·⊤ = 0 false, excluded by 1 ≤ n | yes |
| Description: Lean content | "four theorems and the twenty-two definitions they need", "its only warnings the `sorry` of each of the four theorems" | 26 declarations: 4 `theorem`, 22 definitions; elaboration gives 4 `sorry` warnings (lines 226, 231, 237, 254) and nothing else | yes |
| Description: change outside the folder | "the one path outside the roadmap folder is `TauCetiRoadmap/AlgebraicTopology/README.md`"; "nothing else in that folder changes" | diff against main: 4 files, of which one outside the folder, `TauCetiRoadmap/AlgebraicTopology/README.md`, 66 added lines, 0 removed, one hunk holding `### 1.7 Attaching 2-cells along loops` | yes |
| Description: headlines and unstated ones | five headlines; three not statable (κ ≠ 0 model spaces; Salvetti complex as a cube complex) | README Summary lists the same five with the same hypotheses; module docstring gives the same two reasons | yes |
| Description: suppliers | LengthSpacesAndPointedLimitsDictionary open and merging first; AlgebraicTopology §1.7; metric theory left to a roadmap on this one and CATZeroSpaces | LengthSpacesAndPointedLimitsDictionary is an open pull request, absent from main, in the merge order; README lines 36–39 and 1502–1508 say the same of CATZeroSpaces | yes |

The rows of the previous review for the untouched statements stand as in that review, of `f79c257`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section changed) | — | — | — | the five citations of the previous review's table are unchanged; AlgebraicTopology §1.7 is at this head, lines 289 onward |

- Changed passages: none in the folder (0 lines since `f79c257`); the title and description were read sentence by sentence against the head: 0 contradicted, 0 changes unstated.
- Elaboration: `Suggested.lean` elaborates with four `sorry` warnings and nothing else; no `set_option`, no sorried definition.
- Dependency check: `depcheck: 36 roadmaps, 142 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed.
- Overlaps: no other open pull request changes this roadmap; no cited id is dropped or defined only by an open revision.

Overlap check: read LengthSpacesAndPointedLimitsDictionary, CoarseGeometryOfGroupsDictionary, GraphsOfSpaces, FreeGroupsAndLimitGroups, FinitenessAndDualityOfGroups; nothing shared (as in the previous review; the lists of closest roadmaps are unchanged).

Source independence: changed passages only: none changed, so 0 passages compared in this round; the previous review's result stands (16 passages compared with 9 sources, none shared; largest share HW08, 20 of 93 locators; contents compared with HW08: independent).

Research link: the layers supply the vocabulary in which Lafont–Ruffoni (2024) state special cubulation of strict hyperbolization, Munro (2025) property FW_n for random groups, Linton (2025) and Louder–Wilton (2024) one-relator results, and Marques–Neves (2017) and Zhou (2020) min–max sweepouts; README Downstream consumers table, with LR24, Mun25, Lin25, LW24 and Zho20 opened at the locators.

## Not verifiable

- [bridson-haefliger] (Definition I.7.37, Example I.7.40, Theorems I.7.50 and II.5.20): no readable copy; cited only in remarks, through LR24, Lea13 and HW08.
- [HW08]: checked in the previous review against the authors' corrected preprint, whose numbering the README declares, not against the journal pagination.
- The seeded sample of source locators was not opened again in this round: the folder is unchanged since the review that checked 50 locators at this head.

## Source issues

- none

## For the human reviewers

- The README cites LengthSpacesAndPointedLimitsDictionary 2.1, 3.1, 4.1 and 4.2, which exist only in the open pull request #6314; it must merge first, as the description's merge order says.
- `TauCetiRoadmap/PolyhedralAndCubicalComplexesDictionary/Suggested.lean` states two of the five headlines (cubical metrics, FW descent); its docstring gives the missing carriers for the other three (model spaces for κ ≠ 0; the Salvetti complex as a term).
- Bridson–Haefliger's book was not read (no legal copy); the README uses it only for remarks, through LR24, Lea13 and HW08.
- HW08 is cited by the numbering of the authors' corrected preprint, read from a page of one of its authors; the journal's pagination was not compared.
