# Review of AlgebraicTopology (pull request #6414 at f742325)

**Verdict:** accepted

**Summary.** An incremental re-review of the 11 lines changed since `7cbd246`, together with the pull request's title and description. The route of §1.7 now places its two open sets in the path component of x in the thickened space, which is where the two-open theorem of §1.4 applies, and `Suggested.lean` uses the pinned name `continuous_subtypeVal`; neither change alters a statement, and the description states both truthfully. No finding remains, so the folder is accepted; one small correction and two format notes are carried from the previous review, all three about text this round's changes did not touch or optional, none blocking, and nothing is left for a human to decide.

## C01 — Untouched text: three Tau Ceti names in §5.0, §8.8 and the supplier contracts are declared nowhere at the pin

This text is outside the supplier addition and is not this pull request's to repair. `TauCeti.singularChainFiltration` (lines 1675 and 5506), `TauCeti.filteredSpaceAbutmentIso` (lines 1679 and 5511) and `TauCeti.fundamentalGroupFunctor_map_bijective_cellularClassifyingSpace` (lines 3553 and 5227) name no declaration of the pinned Tau Ceti, so a reader who looks them up finds nothing: a whole-word search of the pin finds only the longer name `singularChainFiltrationCokernelIso`. The pin has `TauCeti.chainFiltration` and `TauCeti.chainFiltrationAbutmentIso` (`AlgebraicTopology/Singular/FilteredSpace/ChainFunctor.lean`) and `TauCeti.fundamentalGroupFunctor_map_bijective_of_cwComplex` (`AlgebraicTopology/ClassifyingSpace/MapsToAspherical.lean`). A separate pull request would replace the three names.

## N01 — §1.7 records its inputs and its consumer only in its own *Needs:* line

The Layer 1 Dependencies line, the list of what is taken from Mathlib and Tau Ceti, and the downstream consumers do not mention the Tau Ceti declarations §1.7 consumes or PolyhedralAndCubicalComplexesDictionary 9.2, which uses it. One line in each would complete the record; optional.

## N02 — §1.7 could name the Tau Ceti special case it generalises

The closing sentence of §1.7 on Tau Ceti's presentation complexes describes `TauCeti.PresentationComplex.fundamentalGroupMulEquiv` without naming it. Naming it would show an implementer what to adapt; optional.

## Previous findings

The previous review, of `7cbd246`, had no finding (no R01); its small corrections and format notes are accounted for instead.

- C01 (route of §1.7, two open sets) — repaired: "the route runs inside the path component of x in the thickened space, with the traces of the two open sets" (lines 312–314); the repair introduces no new problem.
- C02 (three undeclared Tau Ceti names, untouched text) — not repaired: the names stand at lines 1675, 1679, 3553, 5227, 5506, 5511; restated as C01 above.
- N01 (inputs and consumer of §1.7 recorded only in its *Needs:* line) — not repaired: the README names PolyhedralAndCubicalComplexesDictionary nowhere; restated as N01.
- N02 (name the Tau Ceti special case) — not repaired: the closing sentence of §1.7 is unchanged; restated as N02.
- N03 (deprecated `continuous_subtype_val`) — repaired: `continuous_subtypeVal` at lines 489, 492, 496 of `Suggested.lean`; elaboration now gives the 22 `sorry` warnings only.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.7 route, two-open step, as reworded | X a point, two cells attached along the constant loop | Y = S²∨S²; Y∖X = two disjoint open discs, not path connected; in the thickened space the complement of X is two discs joined by strips at x: contractible | §1.4 applies in the thickened space, not in Y; the new sentence says so | none |
| §1.7 route for X not path connected | X = {x}⊔S¹, one cell along the constant loop | thickened space = (S² with a strip)⊔S¹; path component of x contains both open sets' traces; π₁(X,x) = π₁(Y,x) = 1, kernel 1 = normal closure of the trivial class | holds | none |
| `properStrongDeformationRetract_of_inverse` after the rename | A = X; A = ∅ ≠ X; A = {0} ⊆ ℝ | A = X: g = r = id, holds. A = ∅: no g : C(X, ∅), vacuous. {0} ⊆ ℝ: g constant, preimage of {0} is ℝ, not compact, so g not proper: hypotheses fail, as they must | elaborated type identical to the one before (the changed term is a proof of continuity of `Subtype.val`) | none |
| Hatcher locators of §1.7 | Proposition 1.26 (a); Corollary 1.28 | hatcher line 2266 (printed p. 50); hatcher line 2353 (printed p. 52) | match | none |

The rows for the untouched statements stand as in the previous review, of `7cbd246`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.7 | AlgebraicTopology §1.3, §1.4, §1.5 | yes | yes: surjection from the free product; two-set kernel with path-connected sets and intersection; wedge-of-circles free-group equivalence | this roadmap's own sections; no other roadmap is cited |

- Source locators checked against the text: 2 (hatcher, Proposition 1.26 (a) and Corollary 1.28), the two the changed section carries; of the seeded sample only "1.7 Attaching 2-cells along loops" falls in the changed passages.
- Library declarations opened at the pin: `continuous_subtypeVal` (Mathlib `Topology/Constructions.lean`, with `continuous_subtype_val` its deprecated alias); the three names of C01 searched whole-word in the pinned Tau Ceti: absent.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AlgebraicTopology/Suggested.lean` exits 0 with 22 `sorry` warnings and nothing else. The elaborated signature of `properStrongDeformationRetract_of_inverse` keeps `[T2Space X] [LocallyCompactSpace X]` and all four properness hypotheses.
- Automatic checks: every check passed on this head. Dependency check: `depcheck: 32 roadmaps, 130 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Changes outside the folder: none besides the pull request's own roadmap folder PolyhedralAndCubicalComplexesDictionary.
- Title and description against the head: the sentences about this folder were read one by one. "added to AlgebraicTopology as §1.7 in this pull request": one heading added, §1.7, after §1.6 and before the layer's Examples. "The only other change in that folder is in its `Suggested.lean` … in three places; no statement changes": the diff against the base is the new section plus three one-word replacements at lines 489, 492, 496, with 0 declarations removed, added or restated. "the paths outside the roadmap folder are" the README and `Suggested.lean` of this folder: true. The validation sentence on the targeted build speaks of the new roadmap's module, which declares nothing; this folder's module elaborates with `sorry` warnings only. No sentence is contradicted and no change of this folder is left unstated. The three other open pull requests that change this folder merge cleanly with this head and the description lists them.
- Overlap check: read CharacteristicClasses, ClassifyingSpaces, GeneralizedCohomology; nothing shared.
- Cross-roadmap citations resolved: PolyhedralAndCubicalComplexesDictionary 9.2 cites AlgebraicTopology §1.7 (its lines 1142–1201, 1303, 1373, 1486) for the kernel statement on an arbitrary, possibly not path-connected X, which is what §1.7 states.

Source independence: changed passages only: 1 reworded sentence of the route of §1.7 compared with 1 source (hatcher, proof of Proposition 1.26 (a)), none shared; arrangement not compared (no layer added, removed or reordered); largest share hatcher.

Research link: §1.7 computes the fundamental groups of Salvetti complexes, the right-angled Artin groups, for PolyhedralAndCubicalComplexesDictionary 9.2, the setting of Charney (2007) and of special cube complexes; rests on the consumer's README and the README's downstream-consumer lines.

## Not verifiable

- The fourteen other targets of the seeded sample (1.6, 4.5, 4.7, 4.8, 5.7, 5.8, 6.2, 6.5, 7.1, 7.4, 8.2, 8.3, 8.4, 8.5) lie in untouched text that no changed passage cites; their locators were not opened in this incremental round.

## Source issues

- none

## For the human reviewers

- none
