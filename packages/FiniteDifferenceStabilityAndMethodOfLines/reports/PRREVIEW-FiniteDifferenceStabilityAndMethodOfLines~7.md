# Review of FiniteDifferenceStabilityAndMethodOfLines (pull request #6217 at bd569cd)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 26 changed lines since `a1b4c2c`. The mathematics of the change is sound. The new definition was checked against the §2.1 text, the zero-space Check, every Layer 2 statement and Check that uses it, [BöS, (1)] at its text, and the description. It is the standard open pseudospectrum for `ε > 0` on a Banach space and is empty for `ε ≤ 0`. It also equals the old residual set wherever the roadmap states anything (proved in a Lean probe), so no target changes meaning. One finding blocks: `Suggested.lean` does not build with `sorry` as its only warning, because a `#check` names a deprecated Mathlib alias. The text was already on `main`, but a build failure blocks wherever it lies, and the fix is one name in four places. Two small corrections (a sentence of the new §2.1 text and a count in the description) and no format notes. Left to a human: Trefethen–Embree, the source with the most locators, could not be read.

## R01 (P2) — `Suggested.lean` does not build with `sorry` as its only warning: a `#check` names a deprecated Mathlib alias

The roadmap's acceptance test is that its Lean file elaborates at the pins with `sorry` as the only warning. Once Mathlib removes the alias, this line stops elaborating. Elaborated at this head, the file gives 48 `sorry` warnings and one more: a deprecation warning at the line `#check @IsStarNormal.spectralRadius_eq_nnnorm` (line 734). At the pinned Mathlib (`Mathlib/Analysis/CStarAlgebra/Spectrum.lean`), that name is an alias of `IsStarNormal.spectralRadius_eq_nnNorm`, marked deprecated since 2026-10-31. This pull request did not write the line: it already stands in the file on `main`, which builds against the same pins. But a build that fails blocks wherever the failure lies.

The smallest change is `#check @IsStarNormal.spectralRadius_eq_nnNorm` on line 734. The README should use the same spelling so that it and the Lean file name one declaration: in the route and the *Needs:* line of §5.1 (lines 545, 555) and in the Mathlib inputs (line 900).

## C01 — §2.1 calls finite-dimensional spaces "the only setting of this roadmap", but Layer 5 works on `ℓ²(ℤ)`

The appositive in the new definition paragraph (README §2.1, line 283) reads "On a finite-dimensional space, the only setting of this roadmap, every spectral point is an eigenvalue". A reader takes this as the whole roadmap's standing hypothesis. It is not: §5.2 (line 565) states von Neumann's criterion on `ℓ²(ℤ)`, and Layers 6 and 8 work with grid functions on `ℤ` and with functions on open sets. What the sentence means is true and checkable. Every statement about the pseudospectrum assumes finite dimension: the five theorems of the Lean section come after `[FiniteDimensional ℂ E]`, and the three matrix theorems act on `EuclideanSpace ℂ (Fin n)`. Possible wording: "On a finite-dimensional space, the only setting in which this roadmap uses the pseudospectrum, …".

## C02 — The description counts six targets after the finite-dimension hypothesis; there are five

The description says: "All six targets of `section Pseudospectra` come after `variable [FiniteDimensional ℂ E]`". At this head the section holds the definition `pseudospectrum` (line 237), which comes before that `variable` line (line 240), and five theorems after it (lines 244, 250, 256, 261, 269). The conclusion drawn from the sentence is right, but the count is not. Possible wording: "All five theorems of `section Pseudospectra` come after `variable [FiniteDimensional ℂ E]`; the definition itself comes before it, on any complex normed space."

## Previous findings

The previous review of this folder (of an earlier pull request) had no finding, no small correction and no format note, so there is nothing to carry over.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.1 definition, `ε ≤ 0` | `T = 0` on `ℂ`, `ε = 0` and `−1`; general `T` | first disjunct needs `0 < ε`: false; residual `< ε ≤ 0`: false; set `∅`; Lean probe proves `= ∅` for every `T` | true, as stated | none |
| §2.1 definition = residual set in finite dimension | `T = 0` on `ℂ`, `ε = 1/2`; general finite-dimensional `E` | `σ = {0}` ⊆ residual set `{abs z < 1/2}`; union is the disc; Lean probe proves equality for every `T`, `ε` | true | none |
| §2.1 parsing of `0 < ε ∧ z ∈ σ ∨ ∃ v, …` | `rfl` against explicit brackets | parses as `(0 < ε ∧ z ∈ σ(T)) ∨ ∃ v, …` | intended reading | none |
| §2.1 [BöS, (1)]: for `ε > 0` on a Banach space, set = `σ ∪ {‖(z−T)⁻¹‖ > ε⁻¹}` | Jordan block `J`, `ε = 0.1`, `z = 0.32` and `0.35` | `σ_min = 0.0936`, `‖R‖ = 10.68 > 10`: in; `σ_min = 0.1103`, `‖R‖ = 9.07 < 10`: out; both sides agree | true (`inf over unit v of ‖(z−T)v‖ = 1/‖R(z)‖` off σ) | none |
| §2.1 shift example | right shift `S` on `ℓ²(ℕ)`, `z = 0`, `ε = 1, 2` | `‖Sv‖ = 1`; `e₀ ∉ range S` so `0 ∈ σ(S)`; `ε = 1`: residual fails, new set contains `0`; `ε = 2`: both contain `0` | true | none |
| §2.1 "the only setting of this roadmap" | §5.2 | `ℓ²(ℤ)` is infinite-dimensional | inaccurate as worded | C01 |
| §2.1 zero-space Check (reworded) | `E = 0` | `E →L E` is the zero ring; `spectrum.of_subsingleton` gives `σ = ∅`; no unit vector; set `∅` for every `ε` | true | none |
| §2.3 Check "`ε = 0` gives `∅`" (affected) | `ε = 0` | `0 < 0` false, residual `< 0` false | true | none |
| `mem_pseudospectrum_iff_exists_mem_spectrum_add` (affected) | `ε ≤ 0`; `ε > 0` | LHS `∅`, RHS needs `‖Δ‖ < ε ≤ 0`: false; for `ε > 0` set unchanged (probe) | true | none |
| `mem_pseudospectrum_iff_resolvent` (affected) | `E = 0`, `ε = 1` | `σ = ∅`, `Ring.inverse 0 = 0`, `1 < 0` false; LHS `∅` | true | none |
| `connectedComponentIn_pseudospectrum` (affected) | `ε ≤ 0` | set `∅`; first clause vacuous; range over empty type, `encard 0 ≤ finrank` | true | none |
| `mem_pseudospectrum_toEuclideanCLM_iff` (affected) | `n = 0`, `A = [a]`, `ε > 0` and `ε ≤ 0` | `σ = {a}`, residual `abs(z − a) < ε`, singular value `abs(z − a)`; `ε ≤ 0`: both false | true | none |
| Description "six targets" | count at head | def line 237 before `variable` line 240; theorems at 244, 250, 256, 261, 269 | five, not six | C02 |
| `#check @IsStarNormal.spectralRadius_eq_nnnorm` (line 734; also on `main`, line 731) | elaboration at head; pinned Mathlib `CStarAlgebra/Spectrum.lean` | 48 `sorry` warnings plus 1 deprecation warning; alias deprecated since 2026-10-31, `spectralRadius_eq_nnNorm` present | build not clean | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 | no roadmap | — | — | *Needs:* line names Mathlib declarations only |

- Changed passages: §2.1 definition paragraph, §2.1 zero-space Check and the [BöS] reference in the README; the docstring and body of `pseudospectrum` in `Suggested.lean`. No file outside the folder changed, no heading, layer or declaration was removed or added, and the record of `main` is intact (8 layers, same ids and titles).
- Source locators checked against the text: 1 ([BöS, (1)], arXiv v1, page 1, BöS line 17–22: the definition for `ε > 0`, a closed operator on a Banach space, resolvent norm `∞` on the spectrum). The TE locator moved in §2.1 could not be read.
- Library declarations opened at the pin: `spectrum.of_subsingleton` (Mathlib/Algebra/Algebra/Spectrum/Basic.lean:165), `Module.End.hasEigenvalue_iff_mem_spectrum` (Mathlib/LinearAlgebra/Eigenspace/Basic.lean:523), `ContinuousLinearMap.spectrum_eq` (Mathlib/Analysis/Normed/Operator/Banach.lean:493), `exists_dual_vector` (Mathlib/Analysis/Normed/Module/HahnBanach.lean:66), the deprecated alias `IsStarNormal.spectralRadius_eq_nnnorm` (Mathlib/Analysis/CStarAlgebra/Spectrum.lean:154). The pinned Tau Ceti has no declaration about pseudospectra.
- Lean probe against the pinned Mathlib with a copy of the new definition: three statements elaborate with no error (the parsing by `rfl`, emptiness for `ε ≤ 0`, equality with the residual set on every finite-dimensional space).
- Elaboration of `Suggested.lean`: 48 `sorry` warnings, one deprecation warning (line 734, R01), no error. `pseudospectrum` carries only `{E} [NormedAddCommGroup E] [NormedSpace ℂ E]`, as intended. The two Layer 8 definitions whose types omit the inner-product binder are untouched and do not need it.
- Automatic checks: one failure, the build check. The deprecation warning is real, so the build is not clean, and that blocks even though the line is untouched text (R01). The bare `import Mathlib` is a note, not raised.
- Dependency check: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Downstream-use check: not run (review of a change). No headline was added or removed, and no headline's meaning changed.

Overlap check: read LaxEquivalenceAndFiniteDifferenceSchemes, NonlinearStabilityOfTimeSteppingSchemes, FiniteVolumeSchemesAndHyperbolicSystems (main), and ConditioningAndPerturbation and KrylovSubspaceMethodsAndOptimalRelaxation (open lists). Pseudospectra are owned here only: ConditioningAndPerturbation puts them out of scope (README line 530), KrylovSubspaceMethodsAndOptimalRelaxation leaves GMRES bounds through pseudospectra outside (line 779), and LaxEquivalenceAndFiniteDifferenceSchemes leaves the Kreiss theorem out (line 407). Nothing is shared. The other open pull request on this folder (#5417) merges cleanly with this one, and no order is needed.

Source independence: changed passages only; 3 passages compared (the §2.1 definition paragraph, the zero-space Check, the docstring) with 1 source (BöS (1)), sharing only the forced phrase "For ε > 0" and the word "spectrum". Largest share TE, 19 of 61 locators. Contents not compared (no layer added, removed or reordered), and TE's text and table of contents could not be read.

Research link: Layer 2's pseudospectra are those of Trefethen and Embree (2005), and the definition now matches the Banach-space definition used by Bögli and Siegl (2014) for the convergence of pseudospectra. Layer 3 is the Kreiss matrix theorem with Spijker's constant, and Layer 8 the Barles–Souganidis (1991) theorem. Rests on the README and on the BöS preprint.

## Not verifiable

- [TE] (2.6), p. 16, now cited for the finite-dimensional identification in §2.1, and TE Theorems 2.2–2.4 behind the affected §§2.2–2.3: the book is not in the sources cache and has no legal open copy.
- The description's statements about the library pull request and the review-site reports: they concern a Tau Ceti state after the pin, where no pseudospectrum declaration exists.

## Source issues

- none

## For the human reviewers

- **Not tested.** [TE] has the largest share of the locators (19 of 61), and §2.1 now cites [TE, (2.6), p. 16] for a different clause. Neither the text nor the table of contents could be read, so wording and arrangement were not compared with it.
