# Review of ArithmeticLocallySymmetricSpaces (pull request #4856 at 7ca2867)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `a3c0f35` (0 lines), so this round read the pull request's title and description against the head. The paragraph of the description on this roadmap agrees with the head: every Tau Ceti declaration it and the *In Tau Ceti:* line of ALS.0.1 name exists at the pin and states what is claimed, and `Suggested.lean` states existence and conjugacy on `TauCeti.IsCartanInvolution` and defines no predicate. Accepted with no finding and no small correction; two format notes carried from the previous review, neither blocking, and one question about the part of the description that could not be read. Nothing is left for a human to decide.

## N01 — The KTheoryLowDegrees entry under *Exact supplier contracts* still says "to a finite field"

The contract entry (lines 5040–5041) reads "homomorphisms from arithmetic subgroups of `Res_{F/ℚ} PGL_n` to a finite field of characteristic `p`", while the scope paragraph (line 4825) and KTheoryLowDegrees §11.6 say the additive group of a finite field. Write "to the additive group of a finite field" there as well.

## N02 — The three Tau Ceti declarations the layers cite are not listed under *From Tau Ceti*

`TauCeti.existsUnique_isDominantIntegral_highestWeight_of_finiteDimensional_irreducible`, `TauCeti.exists_isCompl_of_isKilling` and `TauCeti.casimirElement` are named in Needs lines, two Dependencies lists, the scope paragraph and the LieHighestWeight entry of *From other roadmaps*, but the *From Tau Ceti* subsection (from line 4889) does not name them. A line there naming the three would complete it.

## Questions for the author

- The description's paragraph on this roadmap speaks of the Cartan-involution predicate and `Suggested.lean`. Against `main` the folder also gains ALS.4.14, ALS.4.15 and ALS.6.5 and a new supplier (KTheoryLowDegrees §11.6, used by ALS.6.5). Does the later part of the description (its table of new units) state these? The copy of the description read for this review is cut in the middle of that paragraph, so this could not be checked; if it does not, one sentence in the paragraph on this roadmap would.

## Previous findings

The previous report (of `a3c0f35`) had no finding and no small correction.

- N01 — not repaired: the contract entry still reads "to a finite field of characteristic `p`" (lines 5040–5041). Repeated above as N01.
- N02 — not repaired: the *From Tau Ceti* subsection still does not name the three declarations. Repeated above as N02.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| `IsCartanInvolution.exists` (ALS.0.1), named in the description | `H = 𝔾_m` (`ℝ[t,t⁻¹]`); trivial group (`H = ℝ`) | `𝔾_m`: inversion has twisted points `{z : z z̄ = 1}`, the circle, compact; identity gives `ℝ^×`, not compact. Trivial group: one point, compact | holds; the identity is rightly excluded for `𝔾_m` (pin: `GeneralLinear.not_isCartanInvolution_refl`, `n ≠ 0`) |
| `IsCartanInvolution.conj` (ALS.0.1), named in the description | `𝔾_m` (abelian, inner conjugation trivial); direction of composition | Involutions of `𝔾_m`: identity and inversion; only inversion is Cartan, so `θ′ = θ` as the statement forces. `g ↦ g⁻¹` exchanges the two orders of composition | holds; convention harmless |
| Description: "proves the `GL_n`, transpose-stable-subgroup and `G₁ × G₂` product items … and its `SL_2` and `GL_2` Checks" | each declaration opened at the pin | `GL_n`: `isCartanInvolution_inverseTransposeCoordinateIso`; subgroup: `…inverseTransposeQuotientIso`; product: `isCartanInvolution_tensorProductCongr_iff`; `SL_2`: `…innerConjugationIso_S_inv`; `GL_2`: `not_isCartanInvolution_refl` | all five exist and match |

The diff changes no statement; the rows of the earlier reviews for the untouched statements stand as in the previous review, of `a3c0f35`. No section changed, so there is no table of supplier citations of changed sections.

- Changed since `a3c0f35`: nothing in the folder (README and `Suggested.lean` identical); the files changed outside it belong to the pull request's other roadmap folders, each with its own review. Nothing outside `TauCetiRoadmap/` changes against `main`.
- Title and description: the title describes the whole pull request; for this folder neither `main` nor the head declares a gap, and the folder's part is the three new units and the Cartan record. The visible paragraph on this roadmap was checked sentence by sentence against the head: `TauCeti.IsCartanInvolution` is a structure with the involution law and compactness of the twisted complex points (`TauCeti/Algebra/AlgebraicGroup/CartanInvolution.lean`); ALS.0.1 keeps its statements and has the *In Tau Ceti:* line (line 832); `Suggested.lean` has two theorems and no definition. No sentence is contradicted.
- Library declarations opened at the pin: 13 (the nine of the *In Tau Ceti:* line, the three of N02, `CommHopfAlgCat.innerConjugationIso`, `reductiveCommHopfAlgProperty`), all found under the names given.
- Cross-roadmap citations resolved: KTheoryLowDegrees §11.6 ("Characters of arithmetic lattices") exists on `main`; ALS.4.14, ALS.4.15 and ALS.6.5 are headings at this head.
- Elaboration of `Suggested.lean`: exit 0, two warnings, both `declaration uses sorry` (lines 46 and 53).
- Dependency check: `depcheck: 29 roadmaps, 128 edges, 0 problem(s)`. The automatic checks all passed; the note on `import Mathlib` is not a remark.
- Overlap check: read PotentialAutomorphyInfrastructure, AutomorphicFormsOnReductiveGroups, AdelicAlgebraicGroups; nothing shared. No id of this roadmap is dropped by this or another open pull request; the one other open pull request that changes this folder merges cleanly with this one. The ids this pull request adds to other roadmaps that another open pull request adds too (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4) are not cited by this roadmap; the second to merge renumbers its addition and its citations.
- Seeded sample: no target falls in a changed passage (there is none); no source locator was read this round.

Source independence: changed passages only; 0 passages changed, so 0 compared; largest share ACC+23, 71 of 253 locators as counted at an earlier head; no layer added, removed or reordered since `a3c0f35`, so contents were not compared.

Research link: ALS.4.15 and ALS.6.5 are the boundary comparison (Lemma 5.9(3)) and the small-rank low-degree vanishing (Remark 9.3) that Calegari–Geraghty (2018) use for modularity lifting beyond Taylor–Wiles; ALS.4.14 is Kostant's theorem (1961), used for boundary cohomology by Harder–Raghuram. Rests on the README's sources and on CG18, read.

## Not verifiable

- [Kos61]: no text was read; ALS.4.5 and ALS.4.14 cite it without a locator.
- The description after the cut (the end of the paragraph on this roadmap, the table of new units and whatever follows), and the description's counts over the whole pull request: not read, not recounted.

Automatic checks set aside as false positives: the citation search reports "IntegralHeckeAndGaloisDeterminants Layer 3" as found nowhere; the README writes "Layer 3a", which that roadmap has.

## Source issues

- none

## For the human reviewers

- none
