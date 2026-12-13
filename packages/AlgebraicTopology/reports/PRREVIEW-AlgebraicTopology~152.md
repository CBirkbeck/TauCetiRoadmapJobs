# Review of AlgebraicTopology (pull request #5314 at 081d5ca)

**Verdict:** accepted

**Summary.** An incremental re-review: `TauCetiRoadmap/AlgebraicTopology/` has not changed since `d8eca89`, so this round read the pull request's title and description against the head. Every sentence they make about this folder agrees with it: the seven new units, the three-place rename in `Suggested.lean`, the four passages that now name declarations the pinned Tau Ceti has, the consumers that cite the new units or keep their tokens, and the reasons given for the three declarations on AlgebraicTopology that stay open. Accepted, with no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- The previous report (of `d8eca89`) had no finding, no small correction and no format note; there is nothing to account for.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 8.21, join connectivity (cited by the description for InverseGaloisAndArithmeticFundamentalGroupsPartII §2.6) | K = L = two points; K void; K a point, L void | S⁰*S⁰ = 4-cycle = S¹: a = b = −1, bound 0, path connected and not 1-connected; K void: bound −2+b+2 = b, join is L; point*void = point, bound a | statement true and sharp at a = b = −1 | none |
| 5.9, hypotheses as the description's table summarises them ("Künneth Tor term of the Bockstein of a cross product") | r = s = 1, d = 1; r = 2, s = 1 | d = min(r,s): β_1(x) = u, β_1(y) = v; for r = 2, s = 1: β_1(x) = p·u, which has order p, as a class killed by p must | exponents p^(r−d), p^(s−d) consistent | none |
| `properStrongDeformationRetract_of_inverse` (the description's rename) | diff against `main` read | 3 lines removed, 3 added; each replaces `continuous_subtype_val` by `continuous_subtypeVal` and nothing else | "at three places; the statement is otherwise unchanged" is true | none |
| Title, "Close 17 declared supplier gaps" | counts from the description's own bullets | 15 declarations become citations + 2 that ChromaticHomotopyTheory now states = 17; new units 7+2+6+2+2 = 19 in 5 suppliers; 14 topology citations + 9 kept tokens + 10 open = 33 | title and counts agree with one another | none |

The rows for the untouched statements stand as in the previous review, of `d8eca89`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section of the folder changed) 8.8, re-resolved | ClassifyingSpaces Layer 1, items 1.1 and 1.2 | yes, both headings at this head | yes, as in the previous review | ClassifyingSpaces is not changed by this pull request |

- Description against the head, the sentences about this folder, 9 checked, 9 true: (1) new units §5.9, §5.10, §§8.17–8.21 are the 7 headings the head adds to `main`, none removed, no layer retitled; (2) the `Suggested.lean` change is the three-place rename, 0 declarations added, removed or restated; (3) "four existing passages" are §5.5, §8.8 and two supplier-contract entries, which name `TauCeti.chainFiltration`, `TauCeti.chainFiltrationAbutmentIso`, `TauCeti.fundamentalGroupFunctor_map_bijective_of_cwComplex` and `TauCeti.homotopicQuotientEquivMonoidHomConjQuotientOfCWComplex` (README lines 1614–1618, 3639–3642, 5671, 5951–5956); (4) InverseGaloisAndArithmeticFundamentalGroupsPartII cites §5.10 (its lines 1144, 1755) and §8.21 (line 1035) with no token; (5) the README's Downstream consumers name ArithmeticKTheoryPartII for §5.9, AutomorphicPadicLFunctionsPartII for §8.17 and EtaleHomotopyTypes for §§8.18–8.20, whose folders this pull request does not change; (6) `algtop-borel-construction` is still declared in InverseGaloisAndArithmeticFundamentalGroupsPartII (line 1907) and the five named EtaleHomotopyTypes declarations on AlgebraicTopology are on `main` (its lines 998–1010); (7) §5.10 is the folder's only simplicial-space unit and the README has no bisimplicial material (no occurrence of the word); (8) §5.8 is "Pointed covers and subgroups" and §6.4 states Poincaré–Lefschetz duality by cap product on homology and cohomology groups, with no chain-level ladder; (9) 8.11a owns the metric-ANR and CW-type block, §8.7 the smooth-manifold CW type, and §8.7 needs GeometricTopology §11.3, which exists.
- Changes since `d8eca89`: none in the folder; outside it, a docstring item in `TauCetiRoadmap/ChromaticHomotopyTheory/Suggested.lean` (the description states it) and two added paragraphs in `TauCetiRoadmap/HermitianKTheoryOfPoincareCategories/README.md`, which belong to those folders' reviews and touch nothing AlgebraicTopology cites.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AlgebraicTopology/Suggested.lean` gives 22 `sorry` warnings and nothing else.
- Automatic checks: all passed on this head; the one note (a bare `import Mathlib`) is about form and is not raised.
- Dependency check: `depcheck: 36 roadmaps, 158 edges, 0 problem(s)`; no UPWARD or CYCLE line. No gap token and no "must provide" line in the README. The pull request changes nothing outside the ten folders it names.
- Cross-roadmap citations resolved this round, 3 of 3: ClassifyingSpaces 1.1 and 1.2, GeometricTopology §11.3.
- Overlap check: read ClassifyingSpaces, CharacteristicClasses, GeneralizedCohomology; nothing shared. No id this README cites is dropped by an open pull request, none is defined only by an open revision, and this pull request drops no id of AlgebraicTopology. Of the open pull requests that also change this folder, two merge cleanly with this head and the conflicts of the others lie in other folders' files; the description's shared-folders block lists them.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared this round; the previous comparison stands (largest share hatcher, 103 of about 139 numbered locators); arrangement not compared, since the pull request adds, removes or reorders no layer.

Research link: §5.10 and §8.21 serve the homological-stability argument for Hurwitz spaces (Ellenberg–Venkatesh–Westerland 2016), §5.9 the product step for symplectic K-theory (Feng–Galatius–Venkatesh), §§8.18–8.20 pro-simplicial étale homotopy (Isaksen 2001); this rests on the README's downstream-consumer lines and the consumers' READMEs.

## Not verifiable

- The description's statement that the consumers keeping their tokens are edited by five other open pull requests: those heads were not read in this round.
- The part of the description after the cut of the quoted text was read only for its lines naming this folder.

## Source issues

- none

## For the human reviewers

- none
