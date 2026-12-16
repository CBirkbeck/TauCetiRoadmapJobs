# Review of EnhancedDerivedSheaves (pull request #4629 at 70f8b4d)

**Verdict:** accepted

**Summary.** An incremental re-review of the 75 lines changed since `279a23c`. The previous review had no finding, and this head takes up both of its small corrections: *completeSheaf* is now cited at E4.1, and the `Suggested.lean` docstring names the carriers that the bar and cobar resolutions really lack at the pins. Both repairs are correct, and there is no finding. One small correction remains, not blocking: the rewritten sentence now says the stability predicate is Tau Ceti's, while an earlier bullet of the same docstring still lists it as missing. Nothing is left for a human to decide.

## C01 — The first "not statable" bullet of the `Suggested.lean` docstring still lists as missing three carriers that the pinned Tau Ceti has, and the docstring now contradicts itself on one of them

A reader of the module docstring is told twice about the stability predicate, with opposite answers. The bullet for Layers E0, 0 and E1 (lines 51–53) says those headlines "lack the supplied coherent mapping-space framework (the Kan property of right mapping spaces, categorical equivalences, the stability predicate)"; the sentence this head rewrites (lines 79–81) says that "the stability predicate are Tau Ceti's (`SSet.IsStable`)". The second is right. At the pinned Tau Ceti (`f98bd9c`) all three exist: `SSet.IsStable` (`TauCeti/AlgebraicTopology/Quasicategory/Stable.lean`), `SSet.IsCategoricalEquivalence` (`TauCeti/AlgebraicTopology/Quasicategory/CategoricalEquivalence.lean`) and the Kan-complex instance on right mapping spaces of a quasicategory (`TauCeti/AlgebraicTopology/Quasicategory/RightMappingSpace.lean`).

The smallest repair is in the parenthesis of the first bullet: remove the three items the pin has and name what those headlines do lack (the bullet already names the enhanced ringed-site category D∞(O); the coherent-nerve comparison of `TauCeti.DGSimplicialCategory` would name its own missing carrier). The first bullet is not changed against `main`, so this can also go in a separate pull request.

## Previous findings

- The previous review, of head `279a23c`, had no finding. Its small correction C01 is repaired: README line 1973 now reads "E4.1 (*completeSheaf*); E4.2 (*regularIdeal_quotients*)", and *completeSheaf* is stated in §E4.1, *regularIdeal_quotients* in §E4.2.
- Its small correction C02 is repaired in the sentence it named (docstring lines 74–81, checked below); the earlier bullet that it mentioned in passing still lists the stability predicate as missing, which is C01 above.

## Verified sound

| Statement | Instances tried | Values computed (README or Lean side / independent side) | Result |
| --- | --- | --- | --- |
| §E5:spectra-comparison.2 *Needs:* (README line 1973) | each of the two E4 items against the heading it stands under | *completeSheaf* stated at line 2695; §E4.1 runs 2657–2719. *regularIdeal_quotients* at line 2740; §E4.2 runs 2720–2752 / line says E4.1 and E4.2 | agrees |
| Same line, build order | does E4.1 or E4.2 need E5:spectra-comparison.2? | *Needs:* of *completeSheaf* (line 2718): *presentable_limit_restricted*, *enhancedDerived*; of E4.2 (line 2738): Koszul, E4.1 targets / neither cites E5:spectra-comparison | no cycle |
| Docstring: "adjunctions of quasicategories only in Mathlib's homotopy 2-category `SSet.QCat.bicategory`" | the name at the pinned Mathlib; adjunctions under Tau Ceti's quasicategory files | `instance QCat.bicategory : Bicategory QCat` inside `namespace SSet`, `Mathlib/AlgebraicTopology/Quasicategory/StrictBicategory.lean` / Tau Ceti uses only bicategorical adjunctions there (`CategoricalEquivalence.lean`) | true |
| Docstring: "`FG` is a comonad only up to homotopy" | identity adjunction; a general adjunction in the homotopy 2-category | identity: `FG = id`, strict / in general the 2-cells are homotopy classes, so `(FG)^{•+1}D` is a simplicial object of the homotopy category only | true |
| Docstring: no cofibre or shift functor on a stable quasicategory at the pin | search of `TauCeti/AlgebraicTopology/Quasicategory/` for cofibre, shift, suspension, loop functors | `Stable.lean` has pullback and pushout squares and `IsStable` as a `Prop`; "cofibre" and "suspension" occur in its module docstring only / no functor declared | true |
| Docstring: colimits, limits and stability "are Tau Ceti's" | the three names at the pin | `SSet.coslice.IsColimit` and `SSet.slice.IsLimit` (`Limit/Basic.lean`), `SSet.IsStable` (`Stable.lean`) / all three exist | true |
| Docstring, first bullet (lines 51–53) | the three carriers it lists as missing, at the pin | "lack … the stability predicate" / `SSet.IsStable`, `SSet.IsCategoricalEquivalence`, Kan instance on right mapping spaces exist | C01 |

The rows of the previous review for untouched statements stand as in that review, of `279a23c`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §E5:spectra-comparison.2 | `GeneralizedCohomology` G3.8–G3.9; `BordismFormalGroups` F6.5 | yes, on main, as resolved in the review of `1fc077c` | yes | these two items are unchanged; the changed items (E4.1, E4.2) are this roadmap's own |

- The change since `279a23c`: one README line (1973), seven docstring lines of `Suggested.lean` (74–81), and the generated `PROGRESS.md` and `STATUS.md`, which arrive through the merge of main. Against `main` the folder differs by 32 lines, README and `Suggested.lean` only.
- The record: no layer removed, retitled or added against the merge base (`05dde72`); no Lean declaration removed, added or restated.
- Source locators: the change adds or alters none. The seeded sample (§§0.1–0.4) lies in text the change does not touch, and stands as in the earlier full review.
- Library declarations opened at the pins: `SSet.QCat.bicategory` (Mathlib, `Mathlib/AlgebraicTopology/Quasicategory/StrictBicategory.lean`); `SSet.IsStable`, `SSet.slice.IsLimit`, `SSet.coslice.IsColimit`, `SSet.IsCategoricalEquivalence`, the Kan instance of `RightMappingSpace.lean` (Tau Ceti `f98bd9c`).
- Pull request text: the entry "EnhancedDerivedSheaves: E5:spectra-comparison → 2 … Its `Suggested.lean` docstring names the bar construction of an adjunction and cofibre and shift functors on a stable quasicategory as what the bar and cobar resolutions of §E5:abstract.6 lack at the pins" agrees with this head; the corrected E4.1 pointer falls under the description's rule that *Needs:* paragraphs cite a single section. No file outside `TauCetiRoadmap/` is changed against `main`.
- Overlaps: the E1.6 revision still conflicts with this head in this folder and is covered by the description's rule for shared folders; no cited id is dropped anywhere, and this pull request drops none of this roadmap's ids.
- Automatic checks: all passed. Dependency check: `depcheck: 38 roadmaps, 152 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: ten `sorry` warnings and nothing else; no declaration changed, so the elaborated types stand as in the previous review.

Overlap check: read QuasicoherentSheavesOnPrestacks, PresentableNCategories, DerivedInfinityCategories, PresheavesAndCompletions (open), DerivedModuleAlgebra, AnalyticStacks, SolidAnalyticRings (main), as in the previous review; this change adds no object; nothing shared.

Source independence: 2 passages compared (changed passages only) with 1 source, none shared: the rewritten docstring sentence against HA Definition 4.7.2.2 and Proposition 4.7.3.14, to which it refers only by the forced notation `(FG)^{•+1} D` and `F dⁿ G(D)[n]`; the changed *Needs:* line cites no source; largest share in the changed passages HA; contents not compared, since no layer is added, removed or reordered.

Research link: the changed layer states Lurie's identification of `D(R)` with `HR`-module spectra (Higher Algebra, 2017, Theorem 7.1.2.13) and its comparison with symmetric spectra (Nikolaus–Scholze, Theorem A.7); the README names PrismaticCohomology, HabiroRings, RefinedTraceMethods and StableHomotopyKTheory among its consumers. Rests on the README and on HA as read.

## Not verifiable

- The description's section-checker counts (unsectioned layers, unresolved and cycle counts): they concern the whole tree and the script was not run in this review.
- Nikolaus–Scholze Theorem A.7, pp. 130–131, cited in the unchanged text of §E5:spectra-comparison.2: not among the texts read for this review.

## Source issues

- none

## For the human reviewers

- none
