# Review of AlgebraicTopology (pull request #5314 at 26cc846)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder did not change since `963e02f`, so this round read the pull request's title and description against this head. What they say of AlgebraicTopology is right: the seven new units, the three-place rename in `Suggested.lean`, the sections and library declarations they name, and the gap counts (14 closed, 9 stated with the token kept, 10 not closed) all agree with the diff. Accepted, with two small corrections (one on the description, one carried on untouched text) and no format note; nothing is left for a human to decide.

## C01 — The description does not say which declarations its "33 requests" are, and six declared against AlgebraicTopology are in none of its three groups

The description opens "This pull request works through the declarations made against the algebraic and geometric topology roadmaps" and closes its count with "Of the 33 requests in this area, 10 are not closed; the table below says why for each." A reader takes this to account for every declaration against AlgebraicTopology. On `main` sixteen contracts are declared against it; the description accounts for ten (two closed by §§5.10 and 8.21, five stated by §§5.9 and 8.17–8.20 with the token kept, three in the table of declarations not closed). The other six appear nowhere in it: `algtop-borel-construction`, `bk-homotopy-limit-spectral-sequence`, `bk-tower-convergence`, `nonabelian-lim1`, `reedy-homotopy-limits` and `simplicial-moore-postnikov`. The first is the one a reader will look for: it is declared by InverseGaloisAndArithmeticFundamentalGroupsPartII, whose two other declarations against AlgebraicTopology this pull request closes, and it still stands at this head on a needs line of that README's §3.2 that this pull request edits ("AlgebraicTopology §5.10, Layer 5 (§5.5; gap:algtop-borel-construction), Layer 8") and in its supplier contracts.

One sentence would settle it, for example after the count: "The 33 are the requests of this batch; six further declarations against AlgebraicTopology (`algtop-borel-construction` of InverseGaloisAndArithmeticFundamentalGroupsPartII, and five of EtaleHomotopyTypes) are not part of it and stay as they are." If the Borel-construction request was meant to be in the batch, it needs a row in the table of declarations not closed.

## C02 — Untouched text: README §5.5 and §8.8 name three Tau Ceti declarations that do not exist at the pin

Carried from the previous review; these lines are not part of this change and the fix can go in a separate pull request. The homological Serre paragraph of §5.5 (lines 1599 and 1603, and again in the supplier contracts, lines 5930 and 5935) names `TauCeti.singularChainFiltration` and `TauCeti.filteredSpaceAbutmentIso`, and §8.8 (line 3622, and line 5651) names `TauCeti.fundamentalGroupFunctor_map_bijective_cellularClassifyingSpace`. None of the three is declared at the pinned Tau Ceti, so a reader who searches for them finds nothing.

The nearest declarations at the pin are `chainFiltration` and `chainFiltrationAbutmentIso` in `TauCeti/AlgebraicTopology/Singular/FilteredSpace/ChainFunctor.lean`, and `fundamentalGroupFunctor_map_bijective_of_cwComplex` in `TauCeti/AlgebraicTopology/ClassifyingSpace/MapsToAspherical.lean`. Name the ones that are meant.

## Previous findings

- The previous report (of `963e02f`) had no finding (no R01). Its one small correction, C01 (three undeclared names in §§5.5 and 8.8) — not repaired: lines 1599, 1603 and 3622 are unchanged; written again as C02 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 8.21 simplicial criterion, as cited by InverseGaloisAndArithmeticFundamentalGroupsPartII §2.6 (changed outside the folder) | k = −1; k = 0; m = \|Λ\| − 2 with \|Λ\| = 1 | k = −1: S void, D one vertex, extension says X has a vertex, as the consumer writes; k = 0: D a subdivided arc, extension an edge path; \|Λ\| = 1: m = −1, only nonemptiness | the consumer uses the "enough" clause with S an iterated subdivision of ∂Δ^(k+1) and a disc with boundary \|S\|: what §8.21 states | none |
| 8.5 `properStrongDeformationRetract_of_inverse` (description's rename claim) | occurrences counted | `continuous_subtypeVal` 3, `continuous_subtype_val` 0; diff against the base 3 lines each way | description's "at three places" correct | none |
| Description's unit list for AlgebraicTopology | headings at head against base | added: 5.9, 5.10, 8.17, 8.18, 8.19, 8.20, 8.21 = 7; removed 0; 7+2+6+2+2 = 19 over five suppliers | correct | none |
| Description's gap counts | tokens removed by the whole diff | 13 slugs gone from the changed READMEs, one of them from two consumers = 14 closed (12 on new units, `finite-quadratic-arf` on the library, `smooth-surface-classification` on GeometricTopology §1.7); 14 + 9 + 10 = 33 | counts consistent; coverage unstated, C01 | C01 |

The rows of the previous review for the statements of the folder stand as in the previous review, of `963e02f`: the folder's files are unchanged.

- Description against the head, claims about this folder checked: §5.8 is the classification of pointed covers; §6.4 states Poincaré–Lefschetz duality on homology and cohomology groups, no chain-level ladder; 8.11a is the mapping-space CW-type block and §8.7 the smooth-manifold CW type, needing GeometricTopology §11.3 (lines 3102, 3525); the README has no bisimplicial material; §5.10 is its only simplicial-space unit. StableHomotopyKTheory §§1.19, 2.18, 2.19, 2.23 exist on main under the subjects the description gives.
- Library declarations the description names, located at the pinned Tau Ceti: `filteredSpaceHomologicalSpectralSequence` (`AlgebraicTopology/Singular/FilteredSpace/Homological.lean`), `TauCeti.fatRealization.isPushout_skeleton` (`AlgebraicTopology/FatRealization/Skeleton.lean`), `cohomologyIsoGroupCohomology` (`AlgebraicTopology/Cohomology/Twisted/Direct/GroupCohomology.lean`), `Indecomposables` (`RingTheory/GradedAlgebra/PositivePart.lean`), `SSet.KanComplex.π.mk_eq_mk_iff` (named in `SimplicialSet/KanComplex/HomotopySequence.lean`), `arf` and `traceArf` (`LinearAlgebra/QuadraticForm/Arf/`), `DiscDiff` (`Geometry/Diffeomorphism/Disc.lean`): 8 of 8 found.
- Cross-roadmap citations: the consumer lines of the README (ArithmeticKTheoryPartII, InverseGaloisAndArithmeticFundamentalGroupsPartII, AutomorphicPadicLFunctionsPartII, EtaleHomotopyTypes) agree with the description's table; InverseGaloisAndArithmeticFundamentalGroupsPartII cites §5.10 (its §3.2) and §8.21 (its §2.6) at this head. The README holds no gap token and no "must provide" line.
- Gap contracts on main counted by supplier: AlgebraicTopology 16, GeometricTopology 16 slugs, CharacteristicClasses 3, GeneralizedCohomology 2, EllipticCohomology 8 slugs.
- Record: 0 headings removed, 7 added, no layer removed or retitled; the change against the base is 510 insertions and 3 deletions, the deletions being the Lean rename.
- Elaboration: `lake env lean` on `Suggested.lean` exits with 22 `sorry` warnings and nothing else. The worker's automatic checks all passed.
- Dependency check: `depcheck: 28 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changed outside the ten folders the pull request names.
- Overlap check: read ClassifyingSpaces, CharacteristicClasses, GeneralizedCohomology; nothing shared. The open pull requests that touch this folder merge cleanly with it, and the description states the order for the folder.

Source independence: changed passages only; the folder has no changed passage in this round, so 0 passages compared; the previous review's comparison stands (5 passages with 3 sources, none shared; largest share hatcher, 103 of about 139 numbered locators); arrangement not compared, no layer added, removed or reordered.

Research link: §5.10 and §8.21 serve the homological-stability argument for Hurwitz spaces (Ellenberg–Venkatesh–Westerland 2016), §5.9 the product step for symplectic K-theory (Feng–Galatius–Venkatesh), §§8.18–8.20 pro-simplicial étale homotopy (Isaksen 2001); this rests on the README's downstream-consumer lines and the consumers' READMEs.

## Not verifiable

- The description's statement that the consumers keeping their tokens are edited by five other open pull requests: those heads were not read in this round.

## Source issues

- none

## For the human reviewers

- none
