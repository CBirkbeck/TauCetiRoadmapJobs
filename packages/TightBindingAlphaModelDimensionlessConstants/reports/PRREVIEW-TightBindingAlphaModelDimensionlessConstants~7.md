# Review of TightBindingAlphaModelDimensionlessConstants (pull request #3912 at d342816)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 18 README lines changed since 5cc5df0; the previous review had no finding, and its four small corrections and two format notes are all repaired, the new clauses of 3.1 being true as computed (prefactor and junk values) and every newly cited declaration existing where it is cited. Two small corrections and two format notes remain, none blocking: the new "Var H" of 3.1 does not name its state, and the source line of 3.2 covers less than the section states. The three questions for the human reviewers (scope, the relation to physlib, Layer 4 having no consumer) stand.

## C01 — "Var H" in 3.1 does not say in which state, and in the only state the roadmap defines it is zero

The clause added to 3.1 (line 52) says "the prefactor equals `Var H / (t * cos θ) ^ 2`, so `C_N(d)² = Var H · Var X / (a * t * cos θ)²`". The roadmap's only state is `modeOneState d`, an eigenvector of `openHamiltonian t d` by 1.2, and there the energy variance vanishes: with `t = 1.3` I get `variance (openHamiltonian t d) (modeOneState d) = 0` for `d = 2, 3, 4, 5, 9, 30`, while the prefactor is `4, 2, 1.26687, 0.88889, 0.33783, 0.03869`. The clause is true for the maximal-current state `ψ_x = iˣ · modeOneState_x` (complex, so not a vector of this roadmap's `EuclideanSpace ℝ (Fin d)`), whose `Var H = 4 t² sin²θ (d − 1)/(d + 1)` and whose position distribution is that of `modeOneState d`; there both sides agree (`d = 4`: `1.26687`; `d = 5`: `0.88889`), and `Var H · Var X / (a t cos θ)² = 1.0170290` at `d = 4`.

Write "where, for the maximal-current state `ψ_x = iˣ (modeOneState d)_x` and hopping `t ≠ 0`, the prefactor equals `Var_ψ H / (t * cos θ) ^ 2` and `Var_ψ X = Var_mode1 X`, so …".

## C02 — The source line of 3.2 names a statement that covers `d ≥ 4` only, and none for the two-sided bound

Section 3.2 (line 59) states strict monotonicity on `{d | 3 ≤ d}` and `1 < C_N(d)² < π²/3 − 2` for `4 ≤ d`, and cites `uncertaintyRatioSqForm_strictMonoOn` alone. That statement is `StrictMonoOn uncertaintyRatioSqForm (Ici 5)`, and `coherenceConstantSq d = uncertaintyRatioSqForm (d + 1)`, so it gives monotonicity from `d = 4`; the step from `d = 3` to `d = 4` is `1 < 1.01703` from 3.1, not the cited statement. The bounds are two other statements of the same repository: `one_lt_uncertaintyRatio` (`MaxCurrentState/UncertaintyRatio.lean`, `4 ≤ N`) and `uncertaintyRatio_lt_sqrt_pi_sq_div_three_sub_two` (`MaxCurrentState/LongChainMonotonicity.lean`, `4 ≤ N`). The section's statements are true as written (previous review: no descent for `3 ≤ d ≤ 20000`, `C²(20000) = 1.289739 < 1.289868`); only the locator is short.

Add the two names to the source line and say "monotone for `d ≥ 4` there; the step `d = 3 → 4` is by the values of 3.1".

## N01 — The scope bullet on 1.2 still narrates the state of the pin

"on `TauCeti` `main`, not yet in the pinned `TauCeti` commit" (line 83) is a statement about a moment. Both declarations do exist on Tau Ceti's main branch in `TauCeti/Combinatorics/SimpleGraph/PathGraph/AdjSpectrum.lean`, and not at the pin. A timeless wording would be "(`TauCeti.pathSinVec` and `adjMatrix_pathGraph_mulVec_pathSinVec` in Tau Ceti's `PathGraph/AdjSpectrum.lean`)", with 1.2 citing them once the pin has the file.

## N02 — `eigenvectorBasis` in the `*Needs:*` line of Layer 4 lacks its namespace

It is `Matrix.IsHermitian.eigenvectorBasis` (`Mathlib/Analysis/Matrix/Spectrum.lean`), as its two neighbours on the line are written.

## Previous findings

The previous report (at 5cc5df0) had no finding (no R-numbered remark). Its other remarks at this head:

- C01 — repaired: "1.2 is the multiple by `-t` of the sine-eigenvector equation for the adjacency matrix of the path; `GraphSpectra` §2.6 derives `adjSpectrum_pathGraph` from those eigenvectors" (residue of wording: N01).
- C02 — repaired: "where the prefactor equals `Var H / (t * cos θ) ^ 2` …"; physlib bullet names `uncertaintyRatio_sq_eq_uncertaintyRatioSqForm` "external to this roadmap"; junk values `2` and `0` stated. The repair leaves the state unnamed (C01 above).
- C03 — repaired: "In the setting of 4.1 and with `0 < λ₁ < hT.eigenvalues i0` (every non-`i0` eigenvalue lying in `[0, λ₁]`)".
- C04 — repaired: the description's Layer 2 bullet now reads `hoppingEnergyScale_eq_stepTimeEnergyCost`.
- N01 — repaired: source lines on 3.1, 3.2, 3.3 and Layer 4; 4.1 defines the connected correlation and the non-vacuum eigenvalues (3.2's line is short: C02 above).
- N02 — repaired: "*Consumers:* `TightBindingAlphaModel` 1.1."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.1 new clause: prefactor `= Var H / (t cos θ)²` | `d = 2, 3, 4, 5, 9, 30`; `t = 1.3`, `a = −2.5`; state `iˣ·mode1` and `mode1` | prefactor `4, 2, 1.266874, 0.888889, 0.337833, 0.038695` = `Var_ψ H/(t cos θ)²` each; in `mode1`: `Var H = 0` | true for the maximal-current state only | C01 |
| 3.1 new clause: `C² = Var H · Var X / (a t cos θ)²` | same | `1, 1, 1.0170289890, 1.0370370370, 1.1026639104, 1.2149475542` on both sides | true | C01 |
| 3.1 variance bridge (statement unchanged; cited by the new clause) | same; `a = −2.5` | prefactor · `Var_mode1 X / a²` equals `C²(d)` to 10 digits in all six cases | true | none |
| 3.1 new sentence: junk values at `d = 0, 1` | exact | `d = 0`: `2·(−1)/(1·1)·(0 − 1) = 2`; `d = 1`: factor `2(d − 1) = 0`, so `0` | true | none |
| 3.1 source: `uncertaintyRatio_eq_one_iff`, `uncertaintyRatio_sq_eq_uncertaintyRatioSqForm` | read in the files | `ratio = 1 ↔ N = 2 ∨ N = 3` for `t ≠ 0`, `2 ≤ N`; `ratio² = form (N + 1)` for `t ≠ 0`, `2 ≤ N` | supports 3.1 | none |
| 3.2 source: `uncertaintyRatioSqForm_strictMonoOn` | read in the file | `StrictMonoOn … (Ici 5)`, i.e. `d ≥ 4`; README set is `d ≥ 3`; `C²(3) = 1 < C²(4) = 1.01703` | statement true; locator short | C02 |
| 3.3 source: `tendsto_uncertaintyRatio`, `one_lt_sqrt_pi_sq_div_three_sub_two` | read in the file | limit `√(π²/3 − 2)` as `N → ∞`, `t ≠ 0`; `1 < √(π²/3 − 2) = 1.13572` | supports 3.3 | none |
| 4.1 `connected_bounds` (wording changed) | `T = diag(3, 1, 1/2)`, `i0` at `3`, `λ₁ = 1`, `x = (1,1,1)`, `k = 2` | connected `= 1 + 1/4 = 1.25`; upper bound `1·(3 − 1) = 2`; `0 ≤ 1.25 ≤ 2` | true; README now equals the Lean hypothesis `hlow` | none |
| 4.2 `connected_le_exp` (wording changed) | same instance; previous counterexample without `hlow` | `1.25/9 = 0.1389 ≤ e^{−2 log 3}·3 = 0.3333`; without `hlow`: `2 > 1/2` | true; README now carries the hypothesis | none |

The rows for the untouched statements stand as in the previous review, of `5cc5df0`.

- Source locators checked against the text: 6 physlib declarations in 3 files (`UncertaintyRatio.lean`, `LongChainMonotonicity.lean`, `LongChainLimit.lean`), all present with the hypotheses given in the table.
- Library declarations opened at the pin: `Matrix.IsHermitian.spectral_theorem`, `Matrix.IsHermitian.eigenvectorBasis`, `Matrix.IsHermitian.eigenvalues` (all `Mathlib/Analysis/Matrix/Spectrum.lean`). The pinned Tau Ceti has no `pathSinVec`; Tau Ceti's main branch has `pathSinVec`, `adjMatrix_pathGraph_mulVec_pathSinVec` and `adjSpectrum_pathGraph` in `PathGraph/AdjSpectrum.lean`.
- Cross-roadmap citations resolved: `GraphSpectra` 2.6 on main states the path spectrum (`adjSpectrum_pathGraph`) and derives it from the sine vectors; `TightBindingAlphaModel` 1.1 exists at its open head and cites 3.1–3.2 here.
- Dependency check: `depcheck: 47 roadmaps, 199 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean`: 18 `sorry` warnings, nothing else. The diff changes no Lean statement; there is no `variable` block.
- Automatic checks: all passed; no change outside the folder.
- Pull request text: read against this head; no sentence contradicted (the declaration name of the earlier C04 is corrected).

Overlap check: read TightBindingAlphaModel, GraphSpectra; the path spectrum is owned by GraphSpectra 2.6 and cited here; `coherenceConstantSq` is owned here and consumed by TightBindingAlphaModel 1.1 (which at its head still writes the capitalised `CoherenceConstantSq_two` etc., to be updated there); nothing else shared.

Source independence: changed passages only; 5 passages compared with 1 source (three physlib files, declaration headers and docstrings), none shared; largest share physlib, 18 of 22 locators (file citations); arrangement not compared again (the diff adds, removes and reorders no layer).

Research link: none found for the headline constant `C_N(d)` in refereed literature; the only prior statement of the Layer 3 results read is the 2026 physlib formalisation. Layer 1.2 is the classical path spectrum (Brouwer–Haemers 2012, §1.4.4). Rests on the README and those files.

## Not verifiable

- Ownership against open pull requests: the overlap lists and `TightBindingAlphaModel` were read; the other open roadmaps were not read in full.

## Source issues

- none

## For the human reviewers

- **Scope.** Layer 3's results on `C_N(d)` cite no refereed source; the only prior statement found is `PhyslibAlpha/CondensedMatter/TightBindingChain/MaxCurrentState/` in physlib (2026), now cited at 3.1–3.3. Layers 1, 2 and 4 are elementary linear algebra and trigonometry.
- **Scope.** The one named consumer, `TightBindingAlphaModel` (open), describes its framework as new definitions with no external source. Layer 4 is cited by no roadmap, this one included.
- **Licence.** `maxCurrent` has the name and formula of physlib's `Current/SpeedLimit.lean`, and `coherenceConstantSq d` equals its `uncertaintyRatioSqForm (d + 1)`; the physlib file headers read state Apache 2.0.
- **Duplication ahead of the pin.** Tau Ceti's main branch already has `TauCeti.pathSinVec` and `adjMatrix_pathGraph_mulVec_pathSinVec` (README 1.2 up to the factor `-t`); the pinned Tau Ceti does not.
