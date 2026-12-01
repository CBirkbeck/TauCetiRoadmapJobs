# Review of StableHomotopyKTheory (pull request #3391 at 7e07ecc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `e4921d5`. The one change is the OrthogonalSpinGroups link in the supplier contracts (README line 2854), which now points to the archived roadmap under `Completed/`. That path resolves on main. Milestone 0C there is the bilinear dictionary with the ring-level base change of isometry groups, which is exactly what this README cites it for, and the open revision of that roadmap keeps both the folder and 0C. No layer or item changes, no supplier is added or dropped, the dependency check is clean and `Suggested.lean` (unchanged) elaborates with `sorry` as its only warning. Accepted, with two small corrections and no format notes, none blocking: the description gives the wrong size for the diff, and, in untouched text, a roadmap is named that exists nowhere. Nothing is left for a human to decide.

## C01 — The description gives the diff as 64 insertions and 40 deletions, but the head's diff against `main` is 60 and 37

The reviewer is asked to read the diff "(64 insertions, 40 deletions)". `git diff --shortstat` from the merge base `e4921d5` to this head gives 18 files changed, 60 insertions and 37 deletions, so a reader who checks finds 4 insertions and 3 deletions missing. Writing "(60 insertions, 37 deletions)" would fix it. For this folder the description is correct: it lists StableHomotopyKTheory once under the link repair and says no `Suggested.lean` or target changes, and the head agrees.

## C02 — Untouched text: README, the supplier-contract preamble (line 2758), the Downstream consumers row (line 2768) and Scope and ownership (line 2786) name a roadmap HomotopyTheoryOfCategories that does not exist

These lines name a roadmap HomotopyTheoryOfCategories, cite its "Layer 4" and its "§§2.3–2.4", and give it Theorem A for basic localizers. No roadmap of that name is on main, in the merge order or at the head of any open roadmap pull request: the name occurs only in this README and in the three open pull requests that carry it. No other README on main mentions basic localizers. A reader cannot follow any of the three citations. This is the earlier review's C04, still present at the new line numbers. For a separate pull request there are two options: name the roadmap that is meant, if one is planned under another title, or rewrite the three passages to say only what this roadmap does not state (Theorem A for an arbitrary basic localizer) and drop the consumer row.

## Previous findings

The earlier review read the head of another pull request that also changes this roadmap. That pull request adds §4.24a (Arlettaz's bound on the Hurewicz kernel), and §4.24a is not in this head. Its C01–C03 concern §4.24a only, so they do not apply here: they stay with that pull request. Its C04 is untouched text and still stands; it is C02 above.

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| Changed link, line 2854 | path from `TauCetiRoadmap/StableHomotopyKTheory/`; main `244e895`; the open revision of OrthogonalSpinGroups | `../../Completed/OrthogonalSpinGroups/README.md` exists on main and at the merge base; `TauCetiRoadmap/OrthogonalSpinGroups/` exists on neither; the revision edits only `Completed/OrthogonalSpinGroups/` | resolves, and survives the revision |
| OrthogonalSpinGroups 0C as cited ("bilinear/quadratic base change") | 0C on main (line 368) and at the revision's head (line 516) | both: O(Q) ≃* O(polarBilin Q) when 2 is invertible, plus O(β) →* O(β.baseChange S) over a commutative ring | citation matches 0C |
| 0C's dictionary, degenerate characteristic | 𝔽₂², Q = xy, B = polarBilin Q | O(Q) = {id, swap}, order 2; B alternating and nondegenerate, so O(B) = SL₂(𝔽₂), order 6 | groups differ, so 0C's "2 invertible" hypothesis is needed |
| 0C as §4.27 uses it, over ℤ | J = ⟨1⟩⊥⟨−1⟩, b = xx′ − yy′ | O_ℤ(J) = {diag(±1,±1)}, order 4 (norm-±1 vectors are (±1,0), (0,±1)); injects into O(1,1)(ℝ) | ring-level base change needs no 2⁻¹; pinned `isometryGroupBaseChange` realises it |
| §4.27 cofinality (the consumer of 0C) | L = 0, ⟨1⟩, E₈ | L⊥(−L)⊥J: rank 2, 4, 18; signature (1,1), (2,2), (9,9); odd, indefinite, unimodular, so ≅ J¹, J², J⁹ | holds; matches its Check |
| C02, the name HomotopyTheoryOfCategories | merge order; main; open heads; the phrase "basic localizer" on main | 0 lines in the merge order; on main only this README (lines 2758, 2768, 2786); open heads only those carrying this README; the phrase appears in no other README | the cited roadmap does not exist |

- Source locators checked against the text: none. The change carries no locator, and every target of the seeded sample lies in text that the change neither touches nor affects.
- Library declarations opened at the pins: Tau Ceti `TauCeti.SplitK0.grothendieckAddGroupEquiv` (`TauCeti/CategoryTheory/GrothendieckGroup/Split.lean` line 577) and `isometryGroup` and `isometryGroupBaseChange` (`TauCeti/LinearAlgebra/BilinearForm/Isometry.lean` lines 183 and 326); Mathlib `Algebra.GrothendieckGroup` (`Mathlib/GroupTheory/MonoidLocalization/GrothendieckGroup.lean` line 36) and `Skeleton.instMonoid`, `Skeleton.instCommMonoid`, `Skeleton.monoidHom` and `Skeleton.mulEquiv` (`Mathlib/CategoryTheory/Monoidal/Skeleton.lean` lines 60, 80, 111 and 128).
- Cross-roadmap citations of the changed paragraph resolved on main: OrthogonalSpinGroups 0C; GrothendieckEulerForms Layer 2 (line 419); IntegralLattices 0A, 0E, 2C and 6A (6A at line 2464, the others in its supplier table, lines 416–454); BordismFormalGroups F6.2 (§6.2 at line 1973, with the little-2-cubes operad at line 2196) and F6.5 (line 3213, with Sp∞ at line 3239); EllipticCohomology E4.A (line 927); internal §7.31 (line 2673). All eleven relative links in the README resolve, including the anchored link to RepresentationTheory/InductionRestriction, whose anchor is declared at its line 990.
- Automatic checks: all passed at this head. Dependency check output: `depcheck: 42 roadmaps, 350 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the eighteen folders this pull request owns.
- Elaboration: `Suggested.lean` is unchanged and elaborates at the pins with 11 `sorry` warnings and nothing else.
- Record: the README at `e4921d5` and at this head differ only in the link of line 2854. No layer or item is removed, renumbered or retitled, no heading changes, and no Lean declaration is added, removed or restated.
- Overlap check: read GeneralAlgebraicKTheory, GeneralizedCohomology and AlgebraicTopology on main, searching each for the object of the change. None of them states the base change of bilinear-form isometry groups. Its owner is OrthogonalSpinGroups 0C (on main, archived), which this roadmap cites, and the pinned Tau Ceti realises it. Nothing else is shared with respect to the change.
- Source independence: changed passages only. One passage was compared (the changed link, a relative path that carries no source wording), so nothing is shared. The largest share of locators is W IV, on 109 of about 234 lines that carry a locator. Contents were not compared, since no layer is added, removed or reordered.
- Research link: the roadmap is the homotopy foundation of Quillen–Waldhausen algebraic K-theory: Quillen's Theorems A and B and the plus and S⁻¹S constructions (Quillen 1973), Waldhausen's K-theory (1985), and, in §7.31, Pstrągowski's synthetic spectra (2018) as Burklund–Hahn–Senger (2019) use them for vanishing lines. This rests on the README's overview and references.

## Not verifiable

- Seeded sample targets 1.8, 1.15, 2.14, 2.21, 2.33, 3.6, 3.31, 4.18, 4.23, 5.1, 5.17, 6.1, 7.9, 7.11 and 7.14: they lie in text that the change neither touches nor affects, so this review of the change did not check their locators.

Automatic checks set aside as false positives: the folder-scope check, run without this pull request's list of folders, flags the seventeen other roadmap folders that the pull request owns. The signature scanner reports category instances as dropped from Quillen's Theorem A and from both forms of Theorem B, but they are present in the elaborated types under automatic names; it also reports a category as dropped from the freeness theorem for projective modules over continuous functions, where the flagged `C` is the continuous-function notation. The citation resolver reports four names (the acyclicity homology criterion and three plus-construction theorems) as found nowhere, but they are declared in this roadmap's own `Suggested.lean` at lines 166, 192, 203 and 221.

## Source issues

- none

## For the human reviewers

- none
