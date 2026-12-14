# Review of ArithmeticLocallySymmetricSpaces (pull request #4856 at 94f6fb5)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `7ca2867` (0 lines), so this round read the pull request's title and description against the head, this time in full. What they say of this roadmap agrees with the head: the paragraph on the Cartan-involution predicate, the three new units ALS.4.14, ALS.4.15 and ALS.6.5 in the table of new units, and KTheoryLowDegrees as a roadmap cited for the first time. Accepted with no finding and no small correction; two format notes carried from the previous review, neither blocking. Nothing is left for a human to decide.

## N01 — The KTheoryLowDegrees entry under *Exact supplier contracts* still says "to a finite field"

The contract entry (lines 5040–5041) reads "homomorphisms from arithmetic subgroups of `Res_{F/ℚ} PGL_n` to a finite field of characteristic `p`", while the scope paragraph (line 4825) and KTheoryLowDegrees §11.6 say the additive group of a finite field. Write "to the additive group of a finite field" there as well.

## N02 — The three Tau Ceti declarations the layers cite are not listed under *From Tau Ceti*

`TauCeti.existsUnique_isDominantIntegral_highestWeight_of_finiteDimensional_irreducible`, `TauCeti.exists_isCompl_of_isKilling` and `TauCeti.casimirElement` are named in Needs lines, two Dependencies lists, the scope paragraph and the LieHighestWeight entry of *From other roadmaps* (lines 4985–4986), but the *From Tau Ceti* subsection (from line 4889) does not name them. A line there naming the three would complete it.

## Previous findings

The previous report (of `7ca2867`) had no finding and no small correction.

- N01 — not repaired: the contract entry still reads "to a finite field of characteristic `p`" (lines 5040–5041). Repeated above as N01.
- N02 — not repaired: the *From Tau Ceti* subsection still does not name the three declarations. Repeated above as N02.
- The question of the previous report (does the description state the three new units and the new supplier?) is answered: its table of new units has the line "ArithmeticLocallySymmetricSpaces: §ALS.4.14, §ALS.4.15, §ALS.6.5", and its list of roadmaps cited for the first time has "KTheoryLowDegrees (ArithmeticLocallySymmetricSpaces)".

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| `IsCartanInvolution.exists` (ALS.0.1), named in the description | `H = 𝔾_m` (`ℝ[t,t⁻¹]`); `H = SL_2`, `θ = ` inverse transpose | `𝔾_m`: inversion gives twisted points `{z : z z̄ = 1}`, compact; identity gives `ℝ^×`, not compact. `SL_2`: twisted points `{g : ḡᵗ g = 1} = SU(2)`, compact | holds; elaborated type has `reductiveCommHopfAlgProperty ℝ H` as the only hypothesis, as the README states |
| `IsCartanInvolution.conj` (ALS.0.1), named in the description | `𝔾_m` (inner conjugation trivial); `SL_2`, `θ′ = ` conjugate of `θ` by `diag(2, 1/2)` | `𝔾_m`: only inversion is Cartan, so `θ′ = θ`, any `g`. `SL_2`: fixed points `SO(2)` and `g SO(2) g⁻¹`, conjugate by the real point `g`; no hypothesis beyond reductivity needed | holds |
| Description: the folder's change (three units added, predicate dropped, one new supplier) | diff of the folder against `main` | headings added: ALS.4.14, ALS.4.15, ALS.6.5; removed: none; Lean: `IsCartanInvolution` removed, two theorems kept; KTheoryLowDegrees occurs 0 times on `main`, 5 times at head | description agrees on each |

The diff changes no statement; the rows of the earlier reviews for the untouched statements stand as in the previous review, of `7ca2867`. No section changed, so there is no table of supplier citations of changed sections.

- Changed since `7ca2867`: nothing in the folder (README and `Suggested.lean` identical); the two files changed outside it (AutomorphicSpectralTheory, GanGrossPrasadUnitaryGroups) belong to the pull request's other roadmap folders, each with its own review. Nothing outside `TauCetiRoadmap/` changes against `main`.
- Title and description, read in full at this head: the paragraph on this roadmap (predicate defined at the pin, ALS.0.1 keeps its statements with an *In Tau Ceti:* line at line 832, `Suggested.lean` states `IsCartanInvolution.exists` and `IsCartanInvolution.conj` on Tau Ceti's predicate and defines none) is not contradicted; the table of new units names the three added headings (lines 3669, 3704, 4632); the new supplier is named; "51 README files and eight Lean files" recounted from the diff against `main`: 51 and 8; the sentence that AutomorphyLiftingBeyondTaylorWiles adds ALS.6.5 to its list of this roadmap's sections agrees with that folder's diff. No layer or item of the README on `main` is removed or retitled, and the description claims none. The description's counts of gaps over the whole pull request were not recounted.
- Library declarations: the `#check`ed types of the two theorems were compared with ALS.0.1; no binder lost.
- Cross-roadmap citations resolved: KTheoryLowDegrees §11.6 exists on `main`.
- Elaboration of `Suggested.lean`: exit 0, two warnings, both `declaration uses sorry` (lines 46 and 53).
- Dependency check: `depcheck: 24 roadmaps, 107 edges, 0 problem(s)`. The automatic checks all passed; the note on `import Mathlib` is not a remark.
- Overlap check: read PotentialAutomorphyInfrastructure, AutomorphicFormsOnReductiveGroups, AdelicAlgebraicGroups; nothing shared. No id of this roadmap is dropped by this or another open pull request; the one other open pull request that changes this folder merges cleanly with this one, and the description names it. The ids this pull request adds to other roadmaps that another open pull request adds too (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4) are not cited by this roadmap; the second to merge renumbers its addition and its citations.
- Seeded sample: no target falls in a changed passage (there is none); no source locator was read this round.

Source independence: changed passages only; 0 passages changed, so 0 compared; largest share ACC+23, 71 of 253 locators as counted at an earlier head; no layer added, removed or reordered since `7ca2867`, so contents were not compared.

Research link: ALS.4.15 and ALS.6.5 are the boundary comparison (Lemma 5.9(3)) and the small-rank low-degree vanishing (Remark 9.3) that Calegari–Geraghty (2018) use for modularity lifting beyond Taylor–Wiles; ALS.4.14 is Kostant's theorem (1961), used for boundary cohomology by Harder–Raghuram. Rests on the README's sources and on CG18, read.

## Not verifiable

- [Kos61]: no text was read; ALS.4.5 and ALS.4.14 cite it without a locator.
- The description's counts over the whole pull request (149 declarations, 106 units, 128 citations): not recounted; they concern the other folders.

Automatic checks set aside as false positives: the citation search reports "IntegralHeckeAndGaloisDeterminants Layer 3" as found nowhere; the README writes "Layer 3a", which that roadmap has.

## Source issues

- none

## For the human reviewers

- none
