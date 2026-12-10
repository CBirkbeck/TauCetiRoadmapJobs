# Review of EllAdicHomotopyTypesAndWeights (pull request #4811 at 340fcd3)

**Verdict:** accepted

**Summary.** An incremental re-review of 53 changed lines since `a1addea`. The supplier contracts with Mathlib and Tau Ceti now cite each declaration by its name and file alone, without commit hashes or line numbers, and two file paths are corrected; every declaration named is in the file named at the pins of the lake manifest, which repairs the previous small correction. No finding. There are two small corrections (the description does not mention this change; the supplier gaps the roadmap already has on `main`) and one format note carried over; none blocks, and nothing is left for a human to decide.

## C01 — The description does not say that this roadmap's contracts with Mathlib and Tau Ceti were rewritten

A reader of the description learns of the same kind of change in QSeriesPartitionsAndMockModularForms and in MappingClassGroupsAndCanonicalRepresentations, but not here, and would take the seven changed paragraphs of this README for part of the gap closure. The description does not name this roadmap; at this head its paragraphs "From Mathlib" and "From Tau Ceti" (lines 987–1001) differ from `main` in every library citation.

A sentence such as the following would do: "In EllAdicHomotopyTypesAndWeights, the supplier contracts with Mathlib and Tau Ceti cite each declaration by its name and file at the pins of the lake manifest, without commit hashes or line numbers; `ChainComplex.linearYonedaObj` is cited in `Mathlib/Algebra/Homology/LinearYonedaObj.lean`, `TopCat.singularCup` in `TauCeti/AlgebraicTopology/Cohomology/Cup/Basic.lean` and the Mittag-Leffler theorems for module towers in `MittagLeffler/Basic.lean`, where the pins have them."

## C02 — Untouched text: eleven supplier contracts still say what a supplier "must provide"

The same text is on `main`, so this does not block. Six contracts carry a gap token (lines 1049, 1059, 1065, 1079, 1081, 1083: the finite-component étale presentation from EtaleHomotopyTypes, compatible good-cover refinements from ComplexComparisonPartII, the geometric mixed Hodge realization from MotivicEtaleKTheory, and the weight filtration over an arbitrary base, the weight bounds for ordinary cohomology and the weights of H¹ of a normal variety from DeligneWeightsAndPurity), and five more address RationalHomotopyModels in the same words (lines 1015–1023). Each leaves a statement without an owner. The repair is the one this pull request made for the unipotent category of a normal variety: state each in its supplier as a new section at the end of the layer whose subject it is, and cite that section; or state it in this roadmap where it is special to it.

## N01 — Untouched text: the README cites sources by line numbers of a private text extraction

About a hundred locators, for example "(weil-II line 3956)" and "(poids line 164)" in the statement of §8.4 (line 866), name a place a reader of the published paper cannot find. Each stands beside the source's own section and page number, so deleting the parentheticals is enough. This belongs in a separate pull request.

## Previous findings

- The previous report (accepted at `a1addea`) had no finding.
- Its C01 — repaired: "Use the Mathlib pinned in the repository’s lake manifest" (line 987); "At the Tau Ceti pinned in the lake manifest" (line 997); no commit hash and no line number of a library file remains in the README. The repair introduced no new problem.
- Its N01 — not repaired; carried as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result / change |
|---|---|---|---|
| Mathlib contract, line 987: six `DividedPowerAlgebra` names in `RingTheory/DividedPowerAlgebra/Init.lean`; `ExteriorAlgebra` in its `Basic.lean` | Each name at Mathlib `9a422c5` | `DividedPowerAlgebra` 98, `dp` 126, `dp_mul` 170, `algHom_ext` 234, `lift` 345, `map` 417; `ExteriorAlgebra` abbrev at 60 | All in the files named |
| Line 989: `ChainComplex.linearYonedaObj` now in `Algebra/Homology/LinearYonedaObj.lean` | Old file (`CategoryTheory/Abelian/Ext.lean`) and new file at the pin | New file: `def linearYonedaObj` at 55. Old file only uses it (line 62). | The corrected path is right; the old one was wrong at this pin |
| Line 989: `SSet`, `SSet.chainComplex`, `DoldKan.equivalence`, `IsMittagLeffler`, `Localization`, `Q` | Each at the pin | `SSet` 35; `chainComplex` 69; `equivalence` 166; `IsMittagLeffler` 136; `Localization` 95, `Q` 100 | All in the files named |
| Line 991: `d₁₂`, `twoCocycle`, `IsExtension`, `Extension.ofTwoCocycle` "in the same file", `FreeLieAlgebra.lift`, `lowerCentralSeries`; sign and index conventions | Namespaces at the pin; trivial coefficients; k = 1, 2 | `LieModule.Cohomology.d₁₂ f x y = ⁅x,f y⁆ − ⁅y,f x⁆ − f⁅x,y⁆`, so −f([x,y]) for trivial action. `lowerCentralSeries 0 = ⊤`: Γ₁ ↔ index 0, Γ₂ ↔ index 1. `Extension.ofTwoCocycle` at `Extension.lean` 245, `IsExtension` class at 60 | Agrees with the text |
| Line 993: `AB5` for `ModuleCat` in `Algebra/Category/ModuleCat/AB.lean` | Instance at the pin | `instance : AB5 (ModuleCat.{u} R)` at 32 | Agrees |
| Lines 997–999: Tau Ceti DG and cochain carriers | Each at Tau Ceti `f98bd9c` | `IsDGAlgebra` (`Defs.lean` 155), `DGAlgHom` (`Hom/Basic.lean` 50), `IsDGAlgebra.Cohomology` = cycles ⧸ boundaries (172), `algEquivCohomologyOfZero` (247); `singularCochainComplex` = `((toSSet.obj X).chainComplex R).linearYonedaObj k M` (114); `singularCohomology` 150; `singularCup` (`Cup/Basic.lean` 263); `MixedHodgeStructure` 70 | All in the files named; "the same composite" confirmed by the definition |
| Line 1001: tower modules; the two Mittag-Leffler theorems now in `MittagLeffler/Basic.lean` | Each name under `TauCeti/Algebra/Category/ModuleCat/Tower/` at the pin | No `MittagLeffler.lean`; `MittagLeffler/Basic.lean` has `isMittagLeffler_of_isArtinian` (125) and `subsingleton_limOne_of_isMittagLeffler` (216). `lim` 181, `limOne` 185 (`Basic.lean`); pro-zero pair in `ProZero.lean` 78, 91; `limMap_surjective…` `Exact.lean` 139; Milnor triple in `Milnor/Basic.lean` 411, 509, 543; `derivedLimit` 305, `derivedLimitIsoLimComplex` 406 | The corrected path is right; all others in the files named |
| §3.3 Needs (line 341), which the changed line 1001 serves | The Tau Ceti names it cites | `TauCeti.ModuleTower.derivedLimit` exists; DerivedModuleAlgebra §1.1 on `main` names the same declaration as the derived limit | Consistent |

The rows of the previous reviews for untouched statements stand as in the previous review, of `a1addea`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts, From Mathlib (line 989) | DerivedModuleAlgebra (exactness of module and complex limits) | yes: §1.1 "Derived limits of towers", on `main` | yes | unchanged wording; the roadmap's own contract with DerivedModuleAlgebra (line 1029) names the sections |
| Exact supplier contracts, From Tau Ceti (line 1001) | DerivedModuleAlgebra §1.1 | yes, on `main` | yes: the derived limit is `TauCeti.ModuleTower.derivedLimit` there | |
| Exact supplier contracts, From Tau Ceti (line 1001) | DerivedModuleAlgebra §§1.2–1.5 | yes: 1.2 derived completeness, 1.3 completion reflector, 1.4 Koszul tower, 1.5 quotient towers | yes | derived Nakayama is cited as in the previous reviews |
| Exact supplier contracts, From Tau Ceti (lines 999, 1001) | AlgebraicTopology Stage 6; Stage 6, item 0 | yes: Layer 6, §6.0 "Restriction towers and homotopy-square maps"; its README maps Stage 6 item 0 to §6.0 and names `TauCeti.ModuleTower` | yes | |

- Sources: no source locator lies in the changed passages (supplier contracts with the libraries). The seeded targets all lie outside them.
- Library declarations opened at the pins: 21 of Mathlib `9a422c5`, 20 of Tau Ceti `f98bd9c`; all in the files the README names.
- Cross-roadmap citations resolved: 4 (table above), on `main`.
- Dependency check: `depcheck: 33 roadmaps, 160 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head, including the targeted build; six supplier gaps are reported as inherited from `main` (C02).
- Elaboration: `lake env lean` on `TauCetiRoadmap/EllAdicHomotopyTypesAndWeights/Suggested.lean` exited 0 with no output. The file states no declaration and is unchanged, so there was no `#check @` comparison or one-tactic probe to run.
- Record: against the merge base the folder differs in the README only (15 lines each way); no layer, heading or item is removed or retitled and no id is dropped. `STATUS.md` and `PROGRESS.md` are those of `main`. Nothing outside the pull request's own folders is changed.
- Overlaps: the open pull requests that conflict with this one do so in other folders; no id this README cites is dropped by an open pull request.

Overlap check: read RationalHomotopyModels, EtaleHomotopyTypes, CompletedCohomologyPartII; nothing shared with the changed text, which states no mathematics of its own.

Source independence: changed passages only; 7 changed paragraphs read, none cites or paraphrases a source (they name library declarations and files), so 0 passages were compared with 0 sources. Largest share weil-II, as at the earlier reviews. No layer was added, removed or reordered, so the contents were not compared.

Research link: §§8.4–8.5 are Morgan's presentation theorem for the fundamental group (Morgan 1978, Theorem 9.4) in Deligne's ℓ-adic form for normal varieties (Deligne, Weil II 1980, (5.3.8); Poids 1975, §10). Rests on the README's summary and on weil-II and poids as read.

## Not verifiable

- `sga5` and `miller` are settled as uncertified; neither is cited in the changed passages.

## Source issues

- none

## For the human reviewers

- none
