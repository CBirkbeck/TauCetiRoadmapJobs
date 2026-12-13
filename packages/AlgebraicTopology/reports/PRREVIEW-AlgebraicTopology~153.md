# Review of AlgebraicTopology (pull request #5314 at c153c4a)

**Verdict:** accepted

**Summary.** An incremental re-review: since `081d5ca` the folder changed only in its generated `STATUS.md` and `PROGRESS.md`, which a merge of `main` brought in and which are `main`'s files line for line; `README.md` and `Suggested.lean` are unchanged. The title and description still agree with this head in every sentence about this folder, and the three statements the new status text cites (free actions in 8.15, the linking symmetry of 6.5, the Euler values of 7.4) were recomputed and hold. Accepted, with no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- The previous report (of `081d5ca`) had no finding, no small correction and no format note; there is nothing to account for.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 8.15, no free action of C_p×C_p on Sⁿ for n ≥ 0 (the status text says the circle case is the one still open in the library) | n = 0, p = 2 and p = 3; n = 1 | S⁰ has 2 points, orbits of a free action have p² ≥ 4 points: not free; a finite group acting freely on S¹ is a quotient of ℤ, so cyclic, and C_p×C_p is not | README statement true at n = 0 and n = 1 | none |
| 6.5, λ_i(x,y) = (−1)^((i+1)(n−i)) λ_(n−i−1)(y,x) (quoted by the status text) | n = 3, i = 1; n = 5, i = 2; n = 1, i = 0 | exponent 4, sign +1: symmetric on 3-manifolds (RP³: value 1/2 both ways); exponent 9, sign −1: skew on H₂ of 5-manifolds; n = 1: torsion of H₀ is 0, empty | sign agrees with the README's Check on RP³ and with the README's (−1)^(ab), a = n−i, b = i+1 | none |
| 7.4, χ(Sⁿ) = 1 + (−1)ⁿ and χ(U∪V) + χ(U∩V) = χ(U) + χ(V) (cited by the progress text) | n = 0, 1, 2; S¹ as two arcs meeting in two arcs | 2, 0, 2; arcs: χ(U) = χ(V) = 1, χ(U∩V) = 2, so χ(S¹) = 1 + 1 − 2 = 0 | both sides agree | none |
| Title and description, the counts | the description's own bullets | 15 citations + 2 stated by ChromaticHomotopyTheory = 17; AlgebraicTopology's new units §5.9, §5.10, §§8.17–8.21 = 7 headings added against `main`, 0 removed | agree with the head | none |

The rows for the untouched statements stand as in the previous review, of `081d5ca`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section of the folder changed) 8.8, re-resolved | ClassifyingSpaces Layer 1, items 1.1 and 1.2 | yes, both headings at this head | yes, as in the previous review | ClassifyingSpaces is not changed by this pull request |
| (no section of the folder changed) 8.7, re-resolved | GeometricTopology §11.3 | yes, "11.3 Smooth triangulations and combinatorial manifolds" at this head | yes, as in the previous review | re-resolved after the merge of `main` |

- Change since `081d5ca`: `TauCetiRoadmap/AlgebraicTopology/STATUS.md` and `PROGRESS.md` only (31 insertions, 23 deletions); against `main` the folder differs in `README.md` and `Suggested.lean` alone, so both generated files are `main`'s. They state no target of the roadmap and are not this pull request's text.
- Description against the head, the sentences about this folder, 8 re-checked, 8 true: the 7 new units; the three-place rename in `Suggested.lean` (0 declarations added, removed or restated); the four Tau Ceti names `TauCeti.chainFiltration`, `TauCeti.chainFiltrationAbutmentIso` (`AlgebraicTopology/Singular/FilteredSpace/ChainFunctor.lean`), `TauCeti.fundamentalGroupFunctor_map_bijective_of_cwComplex` and `TauCeti.homotopicQuotientEquivMonoidHomConjQuotientOfCWComplex` (`AlgebraicTopology/ClassifyingSpace/MapsToAspherical.lean`) are declared at the pin `f98bd9c`, and the three names the description says were replaced no longer occur as declarations cited by the README; InverseGaloisAndArithmeticFundamentalGroupsPartII cites §5.10 (lines 1143, 1754) and §8.21 (line 1034) and still declares `algtop-borel-construction`; the five EtaleHomotopyTypes declarations named as staying, and `multisimplicial-diagonal` and `simplicial-covering-classification`, are still there; Downstream consumers names the four consumers of the new units (README lines 5070–5077); #3027, #4856 and #5277 are open and #4811 and #5304 are merged, as the description says.
- Library declarations opened at the pin, 6: the four above, `TauCeti.exists_mem_range_singularChainFiltration_arrow` (`AlgebraicTopology/Singular/FilteredSpace/Exhaustive.lean`) and `TauCeti.TopCat.t1Space_of_isPushout` (`Topology/Category/TopCat/Normal.lean`), both cited by §5.10.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AlgebraicTopology/Suggested.lean` gives 22 `sorry` warnings and nothing else.
- Automatic checks: all passed on this head; the one note (a bare `import Mathlib`) is about form and is not raised.
- Dependency check: `depcheck: 35 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line. No gap token and no "must provide" line in the README. The pull request changes nothing outside the ten folders it names.
- Cross-roadmap citations resolved this round, 3 of 3: ClassifyingSpaces 1.1 and 1.2, GeometricTopology §11.3. The changes since `081d5ca` in CharacteristicClasses and GeneralizedCohomology that name this roadmap only rewrite citations of it into the form "AlgebraicTopology §8.3" (and §§4.5, 4.6, 6.4, 8.5, 8.7, 8.8, 8.10, 8.12, 8.13), all of which are headings at this head.
- Overlap check: read ClassifyingSpaces, CharacteristicClasses, GeneralizedCohomology; nothing shared (each names the objects of this roadmap it uses as AlgebraicTopology's). No id this README cites is dropped by an open pull request, none is defined only by an open revision, and this pull request drops no id of AlgebraicTopology; the two other open pull requests that change this folder merge cleanly with this head.

Source independence: changed passages only; the folder's changed passages are generated status text that cites no source, so 0 passages compared this round; the previous comparison stands (largest share hatcher, 103 of about 139 numbered locators); arrangement not compared, since the pull request adds, removes or reorders no layer.

Research link: §5.10 and §8.21 serve the homological-stability argument for Hurwitz spaces (Ellenberg–Venkatesh–Westerland 2016), §5.9 the product step for symplectic K-theory (Feng–Galatius–Venkatesh), §§8.18–8.20 pro-simplicial étale homotopy (Isaksen 2001); this rests on the README's downstream-consumer lines and the consumers' READMEs.

## Not verifiable

- The seeded sample of source locators: none of its targets lies in a changed passage, so no locator was opened this round.
- The part of the description after the cut of the quoted text was not read.

## Source issues

- none

## For the human reviewers

- none
