# Review of TightBindingAlphaModelDimensionlessConstants (pull request #3912 at 5cc5df0)

**Verdict:** accepted

**Summary.** Accepted: no finding. The one finding of the previous review (declarations and modules credited to `GraphSpectra` that existed nowhere) is repaired, and every identity, inequality, equivalence and limit was recomputed and is true as written; `Suggested.lean` elaborates with `sorry` as its only warning. There are four small corrections and two format notes, none blocking. Three questions are left for the human reviewers: whether the subject is in scope (the headline constant is in no refereed source), the relation to an existing public formalisation of the same results, and Layer 4, which nothing consumes.

## C01 — The scope section names two Tau Ceti declarations that are not at the pin, and not the two that 1.2 will actually rest on

The second scope bullet (line 79) says `adjSpectrum_pathGraph` and `largestEigenvalue_pathGraph_four` "have since landed in Tau Ceti (`TauCeti/Combinatorics/SimpleGraph/PathGraph/AdjSpectrum.lean`); 1.2–1.3 will cite them once the pin advances". At the pinned Tau Ceti that file does not exist (`TauCeti/Combinatorics/SimpleGraph/` has `PathGraph.lean` only), so a reader working at the pin finds nothing. On Tau Ceti's main branch the file does exist and has both names, but the declarations 1.2 reduces to are two others in the same file: `TauCeti.pathSinVec`, with the same body as this roadmap's `pathSinVec`, and `SimpleGraph.adjMatrix_pathGraph_mulVec_pathSinVec`, `A(Pₙ) v = 2cos(πj/(n + 1)) v`, of which 1.2 is the multiple by `-t`. Neither `adjSpectrum_pathGraph` nor `largestEigenvalue_pathGraph_four` gives 1.2 or 1.3 (1.3 is from Mathlib's `Real.cos_pi_div_five`, as 1.3 already says).

The sentence is also narrative ("have since landed", "once the pin advances"). A timeless form: "1.2 is the multiple by `-t` of the sine-eigenvector equation for the adjacency matrix of the path; `GraphSpectra` 2.6 derives `adjSpectrum_pathGraph` from those eigenvectors." When the pin has the file, `pathSinVec` and 1.2 should cite `TauCeti.pathSinVec` and `adjMatrix_pathGraph_mulVec_pathSinVec` rather than restate them.

## C02 — Section 3.1 does not say what the prefactor of the variance bridge is, and the identification of `C_N(d)` with an uncertainty ratio is asserted without a named statement

The Conventions (line 9) say `C_N(d)` "is the energy–position uncertainty ratio of the maximal-current state", but the roadmap defines neither that state nor an energy variance, so a reader cannot see why the bridge of 3.1 carries the factor `4 (d - 1) sin²θ / ((d + 1) cos²θ)`. I computed it: the maximal-current state is `ψ_x = iˣ · √(2/(d+1)) · sin(θ(x + 1))`, its position distribution is that of `modeOneState d`, its mean energy is `0`, and `Var H = t² ‖Aψ‖² = 4 t² sin²θ (d - 1)/(d + 1)`. So the factor is `Var H / (t cos θ)²`, and the bridge is exactly `C_N(d)² = Var H · Var X / (a t cos θ)²` with `Var H` replaced by its value.

Say that in one clause of 3.1. And in the scope bullet on physlib, name the statement that makes the identification, `uncertaintyRatio_sq_eq_uncertaintyRatioSqForm` in `MaxCurrentState/LongChainLimit.lean` (for `N ≥ 2`, with `n = N + 1` and `π² sinc²(π/n) = n² sin²(π/n)`), and say that it is outside this roadmap; at `d = 0, 1` the closed form takes the junk values `2` and `0`.

## C03 — Section 4.2 does not repeat the hypothesis on the other eigenvalues

Section 4.2 (line 74) says "With `0 < λ₁ < hT.eigenvalues i0`, prove …"; its Lean statement `connected_le_exp` also assumes that every eigenvalue other than the `i0`-th lies in `[0, λ₁]`, and the bound is false without it (`T = diag(1, 2)`, `i0` the index of eigenvalue `1`, `λ₁ = 1/2`, `x` the other eigenvector, `k = 1`: left side `2`, right side `1/2`). Begin 4.2 with "In the setting of 4.1 and with `0 < λ₁ < …`".

## C04 — The description names a declaration the head does not have

In the Layer 2 bullet of the description, "`hopping_energy_scale_eq_step_time`" is `hoppingEnergyScale_eq_stepTimeEnergyCost` at this head (README 2.4 and `Suggested.lean`). Replace the name.

## N01 — Layers 2 to 4 carry no source locator, and two terms of Layer 4 are not defined

Only 1.2 cites a source. For 3.1–3.3 the physlib statements listed in the scope section could be cited at each claim; for Layer 4 a textbook statement of the spectral theorem for real symmetric matrices would do. "Connected correlation" (4.1) and "non-vacuum eigenvalues" (docstring of `connected_bounds`) are used without saying that they mean `x ⬝ Tᵏ x - μ_{i₀}ᵏ c_{i₀}²` and the eigenvalues other than the `i0`-th.

## N02 — The "Consumers" bullet lists this roadmap's own layers

After "`TightBindingAlphaModel` 1.1", the bullet (line 87) lists "downstream chain coherence constant (`coherenceConstant`, Layer 3)" and the Layer 4 bounds, which are this roadmap's targets, not consumers of it. Name the consumers or end the bullet after `TightBindingAlphaModel` 1.1.

## Verified sound

Earlier findings (review at 5d484a7): R01 repaired (Summary and 1.2–1.3 now cite `GraphSpectra` 2.6 `adjSpectrum_pathGraph` only, which exists on main; 1.2 is called a target; 1.3 cites Mathlib; the residue is C01). C01 repaired (`≈ 1.01703`). C02 repaired (Conventions line 9; six physlib files in scope and references). C03 repaired by the offered marking ("sanity check of the definitions" in twelve docstrings). C04 repaired except the name in C04 above. N01, N02, N03 repaired; N04 repaired (`one_lt_coherenceConstantSq_lt`, lower-camel names). The question on the bridge factor is answered by the computation in C02.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 symmetry of `openChainAdj`, `openHamiltonian`, `positionOp` | `N = 0, 1`; `t = 0`; `a = 0` | symmetric adjacency; real multiple; diagonal. All three proved in the file | true | none |
| 1.2 `openHamiltonian_mulVec_pathSinVec` | `N = 1, 2, 4, 7`; `j = 0, 1, 2, N, N+1, N+3` | residual `≤ 2.7e-15` in every case; boundary terms `sin 0`, `sin(πj)` vanish for all `j` | true for all `N, j` | C01 |
| 1.3 `2cos(π/5) = φ` | exact | `2·(1+√5)/4 = 1.6180339887`; closes from `Real.cos_pi_div_five` and `ring` | true | none (marked sanity check) |
| 2.1 `a / maxCurrent = tauStep`, `0 < a` | `N = 0, 1, 2, 4`; `t = 0, 1.3, -2` | `N=0`: both `-0.3846`; `N=1`, `t=0`: both `0`; `N=4, t=1.3`: both `0.47541` | true | none |
| 2.2 `0 < tauStep`, `t ≠ 0`, `2 ≤ N` | `N = 0, 1, 2`; `t = 0` | `N=0`: `-1/(2\|t\|)`; `N=1`: `0`; `t=0`: `0`; `N=2, t=1.3`: `0.769`. Both hypotheses needed | true | none |
| 2.3 `maxCurrent t a 4 = φ \|a t\|` | `a t = 0, 1` | `0`; `2cos(π/5) = 1.618034 = φ` | true | none |
| 2.4 `ħ/(2 τ) = ħ \|t\| cos(π/(N+1))` | `N = 0, 1, 2, 4`; `t = 0` | `N=0`: both `-2.21`; `N=1`: both `0`; `N=4, t=-2`: both `2.75066` (`ħ = 1.7`) | true by unfolding | none (marked) |
| 3.1 `C²(2) = 1`, `C²(3) = 1`, `C²(4)` | exact, floats | `(8/3)(11/8 − 1) = 1`; `2(3/2 − 1) = 1`; `1.0170289890` both sides | true | none |
| 3.1 variance bridge, `2 ≤ d`, `a ≠ 0` | `d = 1, 2, 3, 4, 5, 9, 30`; `a = 1, -2.5`; `d = 0` | agree to `3e-15` (`d=5`: `1.0370370`; `Var/a² = 7/6`); `d=1`: `0 = 0`; `d=0`: `2` vs `0` | true; `d = 0` excluded | C02 |
| 3.1 `C²(d) = 1 ↔ d = 2 ∨ d = 3`, `2 ≤ d` | `d = 0, 1`; `d = 4..20000` | `C²(0) = 2`, `C²(1) = 0`; `C²(d) > 1` for `4 ≤ d ≤ 20000` | true | none |
| 3.2 `0 < geometricGap 4`; `StrictMonoOn` on `{3 ≤ d}`; `1 < C² < π²/3 − 2` for `4 ≤ d` | `d = 3..20000`; `d = 10⁷` | `1, 1.01703, 1.03704, 1.05622, 1.07359`; no descent; `C²(20000) = 1.289739 < 1.289868`; gap at `10⁷`: `2.58e-7 ≈ 2L/N` | true; `{2 ≤ d}` would fail (`C²(2) = C²(3)`) | none |
| 3.3 limit, `0 < deltaInf` | expansion; `d = 10⁷` | `C² = (π²/3 − 2)(1 − 2/N) + O(N⁻²)`; `√(π²/3 − 2) = 1.13572 > 1` | true | none |
| 4.1 `connected_bounds` | 20000 random spectra, `n ≤ 6`, `k ≤ 7`; `n = 1`; `k = 0`; `μ_{i0} < 0` | difference `= Σ_{j≠i0} μ_jᵏ c_j²`, in `[0, λ₁ᵏ(‖x‖² − c²)]` always; `n=1`: `0`; `k=0`: equality | true | N01 |
| 4.2 `connected_le_exp` | same sample with `0 < λ₁ < μ_{i0}`; without `hlow` | `exp(−k log(μ/λ₁)) = (λ₁/μ)ᵏ`; holds always; without `hlow`: `2 > 1/2` | true as in Lean | C03 |
| Summary, `maxCurrent = \|a t\| λ₁(P_N)` | `N = 4` | `λ₁(P₄) = 2cos(π/5)`, `GraphSpectra` 2.6 | true | none |
| Conventions, `C_N(d)` is physlib's uncertainty ratio | `n = d + 1` | `2(1 − 2/n) = 2(d−1)/(d+1)`; `(π² sinc² + 2 sin²)/6 = (n²+2) sin²/6` | equal for `d ≥ 2` | C02 |

Downstream use: `TightBindingAlphaModel` 1.1 (named in the scope section), "`CM 2 = 0`, `CM 3 = 0`, `0 < CM d` for `d ≥ 4`", 4 clauses: `coherenceConstantSq` → Conventions and `Suggested.lean`; value at 2 → 3.1 `coherenceConstantSq_two`; value at 3 → 3.1 `coherenceConstantSq_three`; `1 < C²(d)` for `4 ≤ d` → 3.2 `one_lt_coherenceConstantSq_lt`. All provided and all in `Suggested.lean`; the probe statements elaborated with no further hypothesis.

- Source locators checked against the text: 1 of 1 (Brouwer–Haemers §1.4.4, printed p. 9: spectrum `2cos(πj/(n+1))`, `j = 1..n`, eigenvectors as differences of cycle eigenvectors, i.e. sines; f003eb44 lines 726–734).
- Outside formalisation opened: 6 physlib files; `threshold`, `maxCurrent`, `uncertaintyRatio_eq_one_iff`, `uncertaintyRatioSqForm_strictMonoOn` (on `n ≥ 5`), `tendsto_uncertaintyRatio`, `one_lt_sqrt_pi_sq_div_three_sub_two` all exist in the files cited.
- Library declarations opened at the pin: `Real.cos_pi_div_five` (Analysis/SpecialFunctions/Trigonometric/Basic.lean), `Real.goldenRatio` (NumberTheory/Real/GoldenRatio.lean), `Real.continuous_sinc` (Trigonometric/Sinc.lean), `Real.pi_gt_three` (Analysis/Real/Pi/Bounds.lean), `SimpleGraph.pathGraph` (Combinatorics/SimpleGraph/Hasse.lean), `SimpleGraph.isHermitian_adjMatrix` (LapMatrix.lean), `Matrix.IsHermitian.eigenvalues`; pinned Tau Ceti has no `PathGraph/AdjSpectrum.lean`; Tau Ceti main has it (C01). No pinned declaration states a Layer 3 or Layer 4 target.
- Cross-roadmap citations resolved: `GraphSpectra` 2.6 `adjSpectrum_pathGraph` exists on main (README and `Suggested.lean`); `TightBindingAlphaModel` 1.1 exists at its open head.
- Dependency check: `depcheck: 46 roadmaps, 197 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean`: 18 `sorry` warnings, nothing else. No `variable` block, so no binder can be lost; `#check @` on the bridge and both Layer 4 statements agrees with the README (4.2 apart, C03).
- Padding probe on a scratch copy: 1.3, 2.1, 2.3, 2.4 and `deltaInf_pos` close in one to three tactics and are marked as sanity checks; 1.2, the monotonicity and the limit did not close under `simp`.
- Automatic checks: all passed; no change outside the folder; no `set_option`, no sorry'd data.

Overlap check: read TightBindingAlphaModel, GraphSpectra; the path spectrum is owned by GraphSpectra 2.6 and cited here; `coherenceConstantSq` is owned here and consumed by TightBindingAlphaModel 1.1 (which at its head still cites the former capitalised names `CoherenceConstantSq_two` etc., to be updated there); nothing else shared. The overlap lists name no other roadmap.

Source independence: 7 passages compared with 2 sources (Brouwer–Haemers §1.4.4; six physlib overviews and docstrings), none shared; largest share physlib, 14 of 16 locators; contents compared with physlib's `TightBindingChain` directory: independent (Layers 1, 2, 4 have no counterpart run there; Layer 3 gathers results of three files).

Research link: none found for the headline constant `C_N(d)` in refereed literature; the only prior statement of the Layer 3 results read is the 2026 physlib formalisation. Layer 1.2 is the classical path spectrum (Brouwer–Haemers 2012, §1.4.4). Rests on the README and those files.

## Not verifiable

- Ownership against open pull requests was checked by a search over all open heads and by reading `TightBindingAlphaModel`; the other open roadmaps were not read in full.

## Source issues

- none

## For the human reviewers

- **Scope.** Layer 3's results on `C_N(d)` cite no refereed source; the only prior statement found is `PhyslibAlpha/CondensedMatter/TightBindingChain/MaxCurrentState/` in physlib (2026). Layers 1, 2 and 4 are elementary linear algebra and trigonometry.
- **Scope.** The one named consumer, `TightBindingAlphaModel` (open), describes its framework as new definitions with no external source. Layer 4 is cited by no roadmap, this one included.
- **Licence.** `maxCurrent` has the name and formula of physlib's `Current/SpeedLimit.lean`, and `coherenceConstantSq d` equals its `uncertaintyRatioSqForm (d + 1)`; I did not read that repository's licence.
- **Duplication ahead of the pin.** Tau Ceti's main branch already has `TauCeti.pathSinVec` and `adjMatrix_pathGraph_mulVec_pathSinVec` (README 1.2 up to the factor `-t`); the pinned Tau Ceti does not (C01).
