# Review of ArithmeticLocallySymmetricSpaces (pull request #4856 at bdfdddf)

**Verdict:** accepted

**Summary.** An incremental re-review of the 57 lines changed since `94f6fb5`: all of them are in the generated `STATUS.md` and `PROGRESS.md`, which the merge of `main` brought in and which are identical to `main`'s; `README.md` and `Suggested.lean` are unchanged. The merge breaks no citation of this roadmap, and what the title and description say of this roadmap still agrees with the head. Accepted with no finding and no small correction; two format notes carried from the previous review, neither blocking. Nothing is left for a human to decide.

## N01 — The KTheoryLowDegrees entry under *Exact supplier contracts* still says "to a finite field"

The contract entry (lines 5040–5041) reads "homomorphisms from arithmetic subgroups of `Res_{F/ℚ} PGL_n` to a finite field of characteristic `p`", while the scope paragraph (line 4823) and KTheoryLowDegrees §11.6 say the additive group of a finite field. Write "to the additive group of a finite field" there as well.

## N02 — The three Tau Ceti declarations the layers cite are not listed under *From Tau Ceti*

`TauCeti.existsUnique_isDominantIntegral_highestWeight_of_finiteDimensional_irreducible`, `TauCeti.exists_isCompl_of_isKilling` and `TauCeti.casimirElement` are named in Needs lines, two Dependencies lists, the scope paragraph and the LieHighestWeight entry of *From other roadmaps* (lines 4985–4986), but the *From Tau Ceti* subsection (from line 4889) does not name them. A line there naming the three would complete it.

## Previous findings

The previous report (of `94f6fb5`) had no finding and no small correction.

- N01 — not repaired: the contract entry still reads "to a finite field of characteristic `p`" (lines 5040–5041). Repeated above as N01.
- N02 — not repaired: the *From Tau Ceti* subsection still does not name the three declarations. Repeated above as N02.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| ALS.0.10 (iii), `K_0(v)/K_1(v) ≅ k_v^×`, which the changed status text reports as realised | `n = 2`, `q_v = 7`; `q_v = 2`; rescaling `g` by `λ` | Character `det(D)/a^{n−1}` on `(a ∗; 0 D)`: under `λ`, `λ^{n−1}det D/(λa)^{n−1}`, unchanged; `q = 7`: quotient of order 6; `q = 2`: trivial, `K_0 = K_1` | holds; well defined on `PGL_n`, onto `k_v^×` for `n ≥ 2` |
| ALS.0.10 Check on projective `Γ_1` at `p = 2`, named in the changed status text | `(3, 1; 8, 3)` | `det = 9 − 8 = 1`; lower-left `8 ≡ 0`; `3² = 9 ≡ 1 mod 8`; `3 ≢ ±1 mod 8` | Check true |
| ALS.0.10 Check `Γ_1 ⊂ Γ_p` strict over `ZMod 7`, named in the changed status text | `diag(1,2)`, `p = 3`; `diag(1,−1)`, `p = 2` | `2³ = 8 ≡ 1 mod 7`, order 3, ratio `≠ 1`; `(−1)² = 1`, order 2, ratio `≠ 1` | Check true |
| ALS.0.11, one prime does not suffice, example in the changed status text | `(1, 1; −3, −2)` | trace `−1`, `det = −2 + 3 = 1`, characteristic polynomial `x² + x + 1`, order 3; mod 3 it is `(1,1;0,1)`; mod 2 it has order 3, not a 2-group | not neat, unitriangular mod 3; consistent with the two-prime criterion |
| `IsCartanInvolution.exists`, `IsCartanInvolution.conj` (ALS.0.1), named in the description | elaborated types at this head | only hypothesis `reductiveCommHopfAlgProperty ℝ H`; conclusion `θ' = (inn g ≪≫ θ) ≪≫ (inn g).symm`; same as at `94f6fb5` | unchanged; agrees with ALS.0.1 |

The diff changes no statement of the README or of `Suggested.lean`; the rows for the untouched statements stand as in the previous review, of `94f6fb5`. No section changed, so there is no table of supplier citations of changed sections.

- Changed since `94f6fb5`: `STATUS.md` (50 lines) and `PROGRESS.md` (7 lines) only, both generated; the folder's difference from `main` is `README.md` and `Suggested.lean` alone (204 insertions, 37 deletions, as before). The files changed outside the folder since `94f6fb5` all come from the merge of `main`; against `main` the pull request changes 59 files, all in its own 51 roadmap folders, and nothing outside `TauCetiRoadmap/`.
- Suppliers changed by the merge: of the 86 roadmaps whose README or Lean file the merge changed, this README cites one, EnhancedDerivedSheaves, which only gains a unit (E5:abstract.6) and list lines; no id is removed. KTheoryLowDegrees §11.6 exists on `main` (heading "Characters of arithmetic lattices"). The pins did not change.
- Title and description, read in full from the live text at this head: the paragraph on this roadmap, the line "ArithmeticLocallySymmetricSpaces: §ALS.4.14, §ALS.4.15, §ALS.6.5" in the table of new units (headings at lines 3669, 3704, 4632), and KTheoryLowDegrees as a roadmap cited for the first time agree with the head; "51 README files and eight Lean files" recounted against `main`: 51 and 8. No layer or item of the README at the merge base (`72435ad`) is removed or retitled. The description's counts over the whole pull request were not recounted.
- Library declarations: the elaborated types of the two theorems were compared with ALS.0.1; no binder lost.
- Elaboration of `Suggested.lean`: exit 0, two warnings, both `declaration uses sorry` (lines 46 and 53).
- Dependency check: `depcheck: 24 roadmaps, 107 edges, 0 problem(s)`. The automatic checks all passed; the note on `import Mathlib` is not a remark.
- Overlap check: read PotentialAutomorphyInfrastructure, AutomorphicFormsOnReductiveGroups, AdelicAlgebraicGroups; nothing shared. No id of this roadmap is dropped by this or another open pull request; #5417, the one other open pull request that changes this folder, merges cleanly with this one. The ids this pull request adds to other roadmaps that another open pull request adds too (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4) are not cited by this roadmap; the second to merge renumbers its addition and its citations.
- Seeded sample: no target falls in a changed passage (none of the README changed); no source locator was read this round.

Source independence: changed passages only; 0 passages of the README or of `Suggested.lean` changed, so 0 compared; largest share ACC+23, 71 of 253 locators as counted at an earlier head; no layer added, removed or reordered since `94f6fb5`, so contents were not compared.

Research link: ALS.4.15 and ALS.6.5 are the boundary comparison (Lemma 5.9(3)) and the small-rank low-degree vanishing (Remark 9.3) that Calegari–Geraghty (2018) use for modularity lifting beyond Taylor–Wiles; ALS.4.14 is Kostant's theorem (1961), used for boundary cohomology by Harder–Raghuram. Rests on the README's sources and on CG18, read.

## Not verifiable

- [Kos61]: no text was read; ALS.4.5 and ALS.4.14 cite it without a locator.
- The description's counts over the whole pull request (149 declarations, 106 units, 128 citations): not recounted; they concern the other folders.
- The links of the generated `STATUS.md` and `PROGRESS.md` to the library's documentation were not followed; the two files are `main`'s, unchanged by this pull request.

Automatic checks set aside as false positives: the citation search reports "IntegralHeckeAndGaloisDeterminants Layer 3" as found nowhere; the README writes "Layer 3a", which that roadmap has.

## Source issues

- none

## For the human reviewers

- none
