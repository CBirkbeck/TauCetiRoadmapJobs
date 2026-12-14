# Review of FiniteDifferenceStabilityAndMethodOfLines (pull request #6217 at 89726ef)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 49 changed lines since `a1b4c2c`. Accepted: no finding. The new definition of the pseudospectrum (§2.1 and `Suggested.lean`), the reworded zero-space Check, the two Mathlib names replaced in §§5.1–5.2 and the supplier contracts, the new reference, every Layer 2 statement that uses the definition, and the description were checked against this head; the one finding and the two small corrections of the previous review are repaired, and the file now elaborates with `sorry` as its only warning. No small correction and one format note, not blocking. Left to a human: Trefethen–Embree, the source with the most locators, could not be read.

## N01 — The new reference [BöS] gives no year

The other entries of the reference list carry a year; the [BöS] entry (README line 992) gives the arXiv identifier only. The arXiv identifier dates the preprint to 2014; adding the year (and the journal, if the published version is meant) would match the list.

## Previous findings

- R01 (a `#check` of the deprecated alias `IsStarNormal.spectralRadius_eq_nnnorm`): repaired. `Suggested.lean` line 734 now reads `#check @IsStarNormal.spectralRadius_eq_nnNorm`, and the README uses the same name in §5.1 (lines 545, 555) and in the Mathlib inputs (line 901). Elaboration at this head: 48 `sorry` warnings, no other warning, no error.
- C01 ("the only setting of this roadmap"): repaired. §2.1 (line 283) now reads "the only setting in which this roadmap uses the pseudospectrum".
- C02 (the description's count of six targets): repaired. The description now reads "All five theorems of `section Pseudospectra` come after `variable [FiniteDimensional ℂ E]`; the definition itself comes before it".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.1 definition, parsing of `0 < ε ∧ z ∈ σ ∨ ∃ v, …` | `rfl` against explicit brackets (Lean probe) | parses as `(0 < ε ∧ z ∈ σ(T)) ∨ ∃ v, …` | intended reading | none |
| §2.1 "for `ε ≤ 0` it is empty" | `T = 0` on `ℂ`, `ε = 0, −1`; general `T` | first disjunct needs `0 < ε`: false; residual `< ε ≤ 0`: false; probe proves `= ∅` for all `T` on any normed space | true | none |
| §2.1 finite-dimensional identification with the residual set, every `ε` | `T = 0` on `ℂ`, `ε = 1/2`; general finite-dimensional `E` | `σ = {0}` inside `{abs z < 1/2}`; probe proves equality (unit eigenvector, residual `0 < ε`) with no `sorry` | true | none |
| §2.1 [BöS, (1)]: for `ε > 0` on a Banach space the set is `{‖(z − T)⁻¹‖ > ε⁻¹}`, norm `∞` on `σ` | Jordan block `J`, `ε = 0.1`, `z = 0.32, 0.35` | `σ_min = 0.0936`, `‖R‖ = 10.68 > 10`: in; `σ_min = 0.1103`, `‖R‖ = 9.07 < 10`: out; `inf ‖(z−T)v‖ = 1/‖R‖` off `σ` | true | none |
| §2.1 shift example | right shift `S` on `ℓ²`, `z = 0`, `ε = 1, 2` | `‖Sv‖ = 1`; `e₀ ∉ range S`, so `0 ∈ σ(S)`; `ε = 1`: residual `1 < 1` false, new set has `0`; `ε = 2`: both have `0` | true | none |
| §2.1 "the only setting in which this roadmap uses the pseudospectrum" | all uses in `Suggested.lean` and README Layer 2 | five theorems after `[FiniteDimensional ℂ E]` (lines 244–269); three on `EuclideanSpace ℂ (Fin n)` (lines 282–303); no other use | true | none |
| §2.1 zero-space Check (reworded) | `E = 0` | endomorphism ring is the zero ring, `σ = ∅`; no unit vector; set `∅` for every `ε` | true | none |
| §2.3 Check "`ε = 0` gives `∅`" (affected) | `ε = 0` | `0 < 0` false; residual `< 0` false | true | none |
| `mem_pseudospectrum_iff_exists_mem_spectrum_add` (affected) | `ε ≤ 0`; `T = 0` on `ℂ`, `ε = 1`, `z = 1/2` | `ε ≤ 0`: LHS `∅`, RHS needs `‖Δ‖ < 0`: false; `Δ = 1/2`: `‖Δ‖ = 1/2 < 1`, `z ∈ σ(Δ)`; LHS true | true | none |
| `mem_pseudospectrum_iff_resolvent` (affected) | `E = 0`, `ε = 1`; `T = 0` on `ℂ`, `z = 0` | zero space: `σ = ∅`, `Ring.inverse 0 = 0`, `1 < 0` false, LHS `∅`; `z = 0`: both sides true through `σ` | true | none |
| `pseudospectrum_subset_iUnion_ball_conditionNumber` (affected) | `n = 0`; `n = 1`, `A = V = [1]`, `d = 1`, `ε = 1/2` | `n = 0`: both `∅`; `n = 1`: set is the disc `abs(z − 1) < 1/2`, `κ = 1`, ball radius `1/2` | true | none |
| `connectedComponentIn_pseudospectrum` (affected) | `ε ≤ 0`; `T = 0` on `ℂ`, `ε = 1` | `ε ≤ 0`: set `∅`, range over empty type, `0 ≤ finrank`; disc: one component containing `0`, `1 ≤ 1` | true | none |
| §5.1 route and *Needs:* `IsStarNormal.spectralRadius_eq_nnNorm` | pinned Mathlib; `B = diag(2, 1)`, `k = 2` | declared (normal element of a C⋆-algebra: `spectralRadius ℂ a = ‖a‖₊`); old name is its deprecated alias; `‖B²‖ = 4 = ρ(B)²` | name exists, supports the route | none |
| §5.2 route and *Needs:* `AddCircle.fourierBasis` | pinned Mathlib | `HilbertBasis ℤ ℂ (Lp ℂ 2 haarAddCircle)`; root-level `fourierBasis` is a deprecated alias; `#check @AddCircle.fourierBasis` in the file elaborates | name exists, is the `ℓ²(ℤ) ≅ L²` isometry | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 | no roadmap | — | — | *Needs:* line names Mathlib declarations only |
| §5.1 | no roadmap | — | — | *Needs:* line names Mathlib declarations only |
| §5.2 | LaxEquivalenceAndFiniteDifferenceSchemes §2.1 | on main, "2.1 Stencils and symbols" | yes | defines `stencilSymbol a θ = ∑ aₘ e^(imθ)`; the copy in `Suggested.lean` has the same body as the owner's |
| §5.2 | LaxEquivalenceAndFiniteDifferenceSchemes §2.3 | on main, "2.3 The von Neumann criterion" | yes | the periodic form on `ZMod N`, cited as the owner of that form |
| §2.2 (affected, unchanged) | ConditioningAndPerturbation §3.1 | on main, "3.1 The Bauer–Fike theorem" | yes | states the residual form used by the Bauer–Fike route |

- Changed passages reviewed: the §2.1 definition paragraph and zero-space Check, the Mathlib names in §5.1 (route, *Needs:*), §5.2 (route, *Needs:*) and the Mathlib inputs, the [BöS] reference; the docstring and body of `pseudospectrum` and one `#check` line in `Suggested.lean`. No file outside the folder changed; no heading, layer or declaration was removed or added (8 layers, same ids and titles as at the merge base).
- Source locators checked against the text: 1 ([BöS, (1)], arXiv v1, page 1, BöS lines 17–22: `ε > 0`, a closed operator on a Banach space, resolvent norm `∞` on the spectrum). The sampled targets that fall in changed or affected text (2.3, 5.1, 5.2) cite [TE], [Is] and [GKO], which could not be read; their locators are unchanged by this pull request.
- Library declarations opened at the pin: `IsStarNormal.spectralRadius_eq_nnNorm` and its deprecated alias (Mathlib/Analysis/CStarAlgebra/Spectrum.lean), `AddCircle.fourierBasis` and the deprecated alias `fourierBasis` (Mathlib/Analysis/Fourier/AddCircle.lean), `ContinuousLinearMap.spectrum_eq` (Mathlib/Analysis/Normed/Operator/Banach.lean), `Module.End.hasEigenvalue_iff_mem_spectrum` (Mathlib/LinearAlgebra/Eigenspace/Basic.lean). The pinned Tau Ceti has no declaration about pseudospectra.
- Lean probe against the pinned Mathlib with a copy of the new definition: three statements proved with no `sorry` and no error (the parsing by `rfl`, emptiness for `ε ≤ 0`, equality with the residual set on every finite-dimensional space).
- Elaboration of `Suggested.lean` at this head: 48 `sorry` warnings, no other warning, no error. `pseudospectrum` carries only `{E} [NormedAddCommGroup E] [NormedSpace ℂ E]`, as the README says; the two Layer 8 definitions whose types omit a section binder are untouched and do not need it.
- Automatic checks: all passed. The bare `import Mathlib` is a note about form, not raised.
- Dependency check: `depcheck: 25 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Description against the head: the title, the quoted old and new bodies, the line numbers (`#check` at line 734, Layer 2 at lines 226–306), the list of changed places and the pins (Lean `v4.37.0-rc1`, Mathlib `9a422c5`) agree with the head. Downstream-use check not run (review of a change); no headline was added, removed or changed in meaning.

Overlap check: read LaxEquivalenceAndFiniteDifferenceSchemes, NonlinearStabilityOfTimeSteppingSchemes, FiniteVolumeSchemesAndHyperbolicSystems (on main; the open list names the same roadmaps through the other open pull request on this folder), and ConditioningAndPerturbation and KrylovSubspaceMethodsAndOptimalRelaxation. Pseudospectra are owned here only: ConditioningAndPerturbation lists them as out of scope (README line 530) and KrylovSubspaceMethodsAndOptimalRelaxation leaves bounds through pseudospectra outside (line 779); no other roadmap on main or open states them. Nothing shared. The other open pull request that changes this folder (#5417) merges cleanly with this one; no order is needed.

Source independence: changed passages only; 3 passages compared (the §2.1 definition paragraph, the zero-space Check, the docstring of `pseudospectrum`) with 1 source (BöS (1)), sharing only the forced phrase "For ε > 0" and the word "spectrum". Largest share TE, 19 of 61 locators. Contents not compared (no layer added, removed or reordered); TE's text and table of contents could not be read.

Research link: Layer 2's pseudospectra are those of Trefethen and Embree (2005), and the definition now agrees with the Banach-space definition of Bögli and Siegl (arXiv 2014) for the convergence of pseudospectra. Layer 3 is the Kreiss matrix theorem with Spijker's constant, Layer 8 the Barles–Souganidis (1991) theorem. Rests on the README and on the BöS preprint.

## Not verifiable

- [TE] (2.6), p. 16, cited in §2.1 for the finite-dimensional residual form, and TE Theorems 2.2–2.4 behind the affected §§2.2–2.3: the book is not in the sources cache and has no legal open copy.
- [Is] Theorems 16.7 and 16.11 and [GKO] Theorem 4.2.7 (§§5.1–5.2, where only Mathlib names changed): the books could not be read; the locators are unchanged from `main`.
- The description's statements about the library pull request and the review-site reports: they concern a Tau Ceti state after the pin, where no pseudospectrum declaration exists.

## Source issues

- none

## For the human reviewers

- **Not tested.** [TE] has the largest share of the locators (19 of 61), and §2.1 cites [TE, (2.6), p. 16] for the finite-dimensional residual form. Neither its text nor its table of contents could be read, so wording and arrangement were not compared with it.
