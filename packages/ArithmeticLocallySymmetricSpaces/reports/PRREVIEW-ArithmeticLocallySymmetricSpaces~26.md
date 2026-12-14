# Review of ArithmeticLocallySymmetricSpaces (pull request #4856 at 05a3627)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `bdfdddf`: the folder is unchanged, and this round read the pull request's title and description against the head. What they say of this roadmap agrees with the head: the ALS.0.1 paragraph, the three new units, KTheoryLowDegrees as a roadmap cited for the first time, and the count of 51 README files and twelve Lean files. Accepted with no finding and no small correction; two format notes carried from the previous review, neither blocking. Nothing is left for a human to decide.

## N01 — The KTheoryLowDegrees entry under *Exact supplier contracts* still says "to a finite field"

The contract entry (lines 5040–5041) reads "homomorphisms from arithmetic subgroups of `Res_{F/ℚ} PGL_n` to a finite field of characteristic `p`", while the scope paragraph (line 4825) and KTheoryLowDegrees §11.6 say the additive group of a finite field. Write "to the additive group of a finite field" there as well.

## N02 — The three Tau Ceti declarations the layers cite are not listed under *From Tau Ceti*

`TauCeti.existsUnique_isDominantIntegral_highestWeight_of_finiteDimensional_irreducible`, `TauCeti.exists_isCompl_of_isKilling` and `TauCeti.casimirElement` are named in Needs lines, two Dependencies lists, the scope paragraph and the LieHighestWeight entry of *From other roadmaps* (lines 4985–4986), but the *From Tau Ceti* subsection (from line 4889) does not name them. A line there naming the three would complete it.

## Previous findings

The previous report (of `bdfdddf`) had no finding and no small correction.

- N01 — not repaired: the contract entry still reads "to a finite field of characteristic `p`" (lines 5040–5041). Repeated above as N01.
- N02 — not repaired: the *From Tau Ceti* subsection still does not name the three declarations. Repeated above as N02.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| Description: `Suggested.lean` "drops the predicate `IsCartanInvolution` it defined, which is equivalent to Tau Ceti's" | the removed definition against the pinned structure | removed: `θ.hom ≫ θ.hom = 𝟙` and compact image of `{p : H → ℂ, p∘θ = star∘p}`; pinned: fields `hom_comp_self`, `isCompact` on the same set | same two conditions; sentence true |
| ALS.0.1 Check `SL_2`, which the description says Tau Ceti proves (`isCartanInvolution_innerConjugationIso_S_inv`) | `S = (0,−1;1,0)`, `g = (a,b;c,d)`, `ad − bc = 1` | `S g S⁻¹ = (d,−c;−b,a) = g⁻ᵀ`; twisted form `g = ḡ⁻ᵀ` is `SU(2)`, `|a|² + |b|² = 1`, bounded and closed | Cartan; Check true |
| ALS.0.1 Check `GL_n`, identity not Cartan (`not_isCartanInvolution_refl`, `n ≠ 0`) | `n = 1`; `n = 0` | `n = 1`: twisted form of the identity is `ℝ^×`, contains `t → ∞`, not compact; `n = 0`: trivial group, compact, identity is Cartan | hypothesis `n ≠ 0` needed and present |
| ALS.0.1 product item (`isCartanInvolution_tensorProductCongr_iff`) | `GL_1 × SO(2)` with `(id, id)`; `SO(2) × SO(2)` | first: `ℝ^× × S¹` not compact, left side false, right side false (first factor); second: torus `S¹ × S¹` compact, both true | iff holds in both instances |
| `IsCartanInvolution.exists`, `IsCartanInvolution.conj` (ALS.0.1), named in the description | elaborated types at this head | only hypothesis `reductiveCommHopfAlgProperty ℝ H`; conclusion `θ' = (inn g ≪≫ θ) ≪≫ (inn g).symm`; as at `bdfdddf` | unchanged; agrees with ALS.0.1 and with the description |

The diff changes no statement of the README or of `Suggested.lean`; the rows for the untouched statements stand as in the previous review, of `bdfdddf`. No section changed, so there is no table of supplier citations of changed sections.

- Changed since `bdfdddf`: nothing in the folder. Outside it, ten files in six of the pull request's own folders (AutomorphicSpectralTheoryPartII, GeometricSatakeAndFusionPartII, IgusaVarietiesAndTorsionConcentrationPartII, PadicLocalLanglandsForGL2QpPartII, PeriodsAndSpecialValues, QSeriesPartitionsAndMockModularForms); this README cites none of the six (0 occurrences of their names). Against `main` the pull request changes 63 files, all README or Lean files of its own 51 roadmap folders.
- Title and description, read in full from the live text at this head (64,840 characters; the quoted copy is cut inside the paragraph on this roadmap): the paragraph on ALS.0.1 agrees with the *In Tau Ceti:* line (README line 832) and with the Lean file's change against `main` (the definition removed, an import added, the two theorems restated on Tau Ceti's predicate); the line "ArithmeticLocallySymmetricSpaces: §ALS.4.14, §ALS.4.15, §ALS.6.5" in the table of new units matches the three headings added (lines 3669, 3704, 4632); KTheoryLowDegrees is listed as cited for the first time by this roadmap (§11.6, on `main`, "Characters of arithmetic lattices"); "51 README files and twelve Lean files" recounted against `main`: 51 and 12. No layer or item of the README at the merge base (`72435ad`) is removed or retitled.
- Library declarations opened at the pin: the eight names of the *In Tau Ceti:* line of ALS.0.1 exist under `TauCeti/Algebra/AlgebraicGroup/` (`CartanInvolution.lean`, `GeneralLinear/CartanInvolution.lean`, `GeneralLinear/CartanInvolution/Subgroup.lean`, `GeneralLinear/InverseTranspose.lean`, `SpecialLinear/CartanInvolution.lean`); the statements of `isCartanInvolution_refl_iff`, `isCartanInvolution_tensorProductCongr_iff`, `not_isCartanInvolution_refl` and `isCartanInvolution_inverseTransposeCoordinateIso` were read.
- Elaboration of `Suggested.lean`: exit 0, two warnings, both `declaration uses sorry` (lines 46 and 53).
- Dependency check: `depcheck: 26 roadmaps, 116 edges, 0 problem(s)`. The automatic checks all passed; the note on `import Mathlib` is not a remark.
- Overlap check: read PotentialAutomorphyInfrastructure, AutomorphicFormsOnReductiveGroups, AdelicAlgebraicGroups; nothing shared. No id of this roadmap is dropped by this or another open pull request; #5417, the one other open pull request that changes this folder, merges cleanly with this one. The ids this pull request adds to other roadmaps that another open pull request adds too (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4) are not cited by this roadmap; the second to merge renumbers its addition and its citations.
- Seeded sample: no target falls in a changed passage (nothing in the folder changed); no source locator was read this round.

Source independence: changed passages only; 0 passages of the README or of `Suggested.lean` changed, so 0 compared; largest share ACC+23, 71 of 253 locators as counted at an earlier head; no layer added, removed or reordered since `bdfdddf`, so contents were not compared.

Research link: ALS.4.15 and ALS.6.5 are the boundary comparison (Lemma 5.9(3)) and the small-rank low-degree vanishing (Remark 9.3) that Calegari–Geraghty (2018) use for modularity lifting beyond Taylor–Wiles; ALS.4.14 is Kostant's theorem (1961), used for boundary cohomology by Harder–Raghuram. Rests on the README's sources and on CG18, read.

## Not verifiable

- [Kos61]: no text was read; ALS.4.5 and ALS.4.14 cite it without a locator.
- The description's counts over the whole pull request (154 declarations, 106 units, 129 citations, 25 closed by the consumer): not recounted; they concern the other folders.

Automatic checks set aside as false positives: the citation search reports "IntegralHeckeAndGaloisDeterminants Layer 3" as found nowhere; the README writes "Layer 3a", which that roadmap has.

## Source issues

- none

## For the human reviewers

- none
