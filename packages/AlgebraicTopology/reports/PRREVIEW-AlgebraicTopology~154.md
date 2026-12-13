# Review of AlgebraicTopology (pull request #5314 at 6874ec7)

**Verdict:** accepted

**Summary.** An incremental re-review: since `c153c4a` nothing in `TauCetiRoadmap/AlgebraicTopology/` changed (0 lines); the one commit since then edits ten lines of GeometricTopology's README. The title and the description were read against this head, in full: every sentence about this folder holds (the seven new units, the four Tau Ceti names and their files, the three-place rename in `Suggested.lean`, the tokens left declared against this roadmap), and so do the counts of the title and the first bullets and the two sentences describing the new commit. Accepted, with no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- The previous report (of `c153c4a`) had no finding, no small correction and no format note; there is nothing to account for.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 8.8, pointed classes `[X,Bπ]_* ≅ Hom(π₁X,π)` and free classes as conjugation orbits (the description says the pinned declarations give both for every path-connected Hausdorff CW complex) | X = S¹; π = S₃ and π = C₃; X a point | S¹, S₃: pointed 6 = \|Hom(ℤ,S₃)\|, free 3 conjugacy classes; C₃: 3 and 3; point: 1 = \|Hom(1,π)\| | both forms agree with the README; non-abelian case separates pointed from free | none |
| 8.21, join connectivity: a- and b-connected give (a+b+2)-connected (cited by the description for InverseGaloisAndArithmeticFundamentalGroupsPartII §2.6) | K = L = S⁰ (a = b = −1); K void (a = −2), L = S¹ (b = 0); K = S⁰, L = S¹ | S⁰*S⁰ = S¹, bound 0: connected, and not 1-connected, so sharp; void*L = L, bound 0 = L's own; S⁰*S¹ = S², bound 1: simply connected | statement true on all three; the void convention m = −2 is consistent | none |
| `properStrongDeformationRetract_of_inverse`, the rename the description reports | diff against `main` of `Suggested.lean` | 3 lines removed, 3 added, each replacing `continuous_subtype_val` by `continuous_subtypeVal`; 0 declarations added, removed or restated | statement unchanged up to the alias; file elaborates | none |
| Title and description, the counts | tokens of the ten changed READMEs at the merge base and at this head | removed: ChromaticHomotopyTheory 4, GeneralAlgebraicKTheoryPartII 6, HermitianKTheoryOfPoincareCategories 1, IndexTheory 2, InverseGalois…PartII 4 = 17; 15 citations (12 + 1 + 2) + 2 stated = 17; new units 7 + 2 + 6 + 2 + 2 = 19 in 5 suppliers; 10 rows not closed | agree with the head | none |
| Description, third bullet, the Check of GeometricTopology 4.5.1 (changed since `c153c4a`) | three-strand formula with and without the `+t` term | with: `t(t + t⁻¹ + 1 + t² − (1 + t + t²)) = t·t⁻¹ = 1`; without: `t(t⁻¹ − t) = 1 − t²` | the head's Check and the description's sentence both say `1 − t²` | none |

The rows for the untouched statements stand as in the previous review, of `c153c4a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section of the folder changed) 8.8, re-resolved | ClassifyingSpaces Layer 1, items 1.1 and 1.2 | yes, both headings at this head | yes, as in the previous review | ClassifyingSpaces is not changed by this pull request |
| (no section of the folder changed) 8.7, re-resolved | GeometricTopology §11.3 | yes, "11.3 Smooth triangulations and combinatorial manifolds" at this head | yes, as in the previous review | the commit since `c153c4a` touches GeometricTopology 4.5.1 and its Scope only |

- Change since `c153c4a`: none in the folder; outside it, `TauCetiRoadmap/GeometricTopology/README.md` (5 insertions, 5 deletions: the Check of 4.5.1 and the Kirby–Siebenmann bullet of Scope and ownership), a folder this pull request owns and that has its own review. Neither passage cites AlgebraicTopology, and no passage of AlgebraicTopology cites either.
- Description against the head, sentences about this folder, 9 checked, 9 true: seven headings added (§5.9, §5.10, §§8.17–8.21), none removed, no layer removed or retitled; `TauCeti.chainFiltration` (`AlgebraicTopology/Singular/FilteredSpace/Basic.lean` and `ChainFunctor.lean`), `TauCeti.chainFiltrationAbutmentIso` (`ChainFunctor.lean`), `TauCeti.fundamentalGroupFunctor_map_bijective_of_cwComplex` and `TauCeti.homotopicQuotientEquivMonoidHomConjQuotientOfCWComplex` (`AlgebraicTopology/ClassifyingSpace/MapsToAspherical.lean`) are declared at the pin; the three names said to be replaced are declared nowhere at the pin and occur nowhere in the README; the six declarations said to stay against this roadmap (`algtop-borel-construction` and five of EtaleHomotopyTypes) and the three not closed (`multisimplicial-diagonal`, `simplicial-covering-classification`, `poincare-boundary-cone`) are still declared by their consumers; Downstream consumers names the four consumers of the new units (README lines 5070–5079); the headings §5.8, §6.4, §8.7 and the label 8.11a that the table of declarations not closed cites exist.
- Description against the head, the rest: the third bullet's two sentences on the new commit agree with GeometricTopology's Scope and ownership and Check as they now read; #3027, #4856, #5277 and #3784 are open, #4811, #5304 and #5313 merged, as the description says; the description (29,140 characters with the generated blocks) was read to its end, past the cut of the quoted text.
- Library declarations opened at the pin, 4 (the four above), and 3 searched and confirmed absent.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AlgebraicTopology/Suggested.lean` gives 22 `sorry` warnings and nothing else.
- Automatic checks: all passed on this head; the one note (a bare `import Mathlib`) is about form and is not raised.
- Dependency check: `depcheck: 35 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line. No gap token and no "must provide" line in the README. The pull request changes nothing outside the ten folders it names.
- Overlap check: read ClassifyingSpaces, CharacteristicClasses, GeneralizedCohomology; nothing shared (each names the objects of this roadmap it uses as AlgebraicTopology's). No id this README cites is dropped by an open pull request, none is defined only by an open revision, this pull request drops no id of AlgebraicTopology, and the two other open pull requests that change this folder merge cleanly with this head.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared this round; the previous comparison stands (largest share hatcher, 103 of about 139 numbered locators); arrangement not compared, since the pull request adds, removes or reorders no layer.

Research link: §5.10 and §8.21 serve the homological-stability argument for Hurwitz spaces (Ellenberg–Venkatesh–Westerland 2016), §5.9 the product step for symplectic K-theory (Feng–Galatius–Venkatesh), §§8.18–8.20 pro-simplicial étale homotopy (Isaksen 2001); this rests on the README's downstream-consumer lines and the consumers' READMEs.

## Not verifiable

- The seeded sample of source locators: the folder has no changed passage, so no locator was opened this round.
- The description's count of nine declarations that have their statement and keep their token: seven were found in consumers at this head (one of ArithmeticKTheoryPartII, four of EtaleHomotopyTypes, two of BorelRegulators); the other two lie in consumers as the open pull requests the description names edit them, which were not read.
- The description's "33 requests": it is consistent with 14 closed in the topology area, 9 kept and 10 not closed, but the description gives no list to count it against.

## Source issues

- none

## For the human reviewers

- none
