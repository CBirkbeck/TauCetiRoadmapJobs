# Review of MeanWidthAndCauchyFormulas (pull request #7719 at f8019b2)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 48 changed lines since `c3f1592`. The change adds §3.4 and its declaration at the end of `Suggested.lean`. §3.4 says that a measurable function, positively homogeneous of degree one and bounded on the sphere, integrated against a measure invariant under the linear isometries with finite first absolute moment, gives that moment times the function's spherical average. Accepted: the statement, its route, its four Checks and its Lean signature hold in every case computed: dimensions 0, 1, 2 and 3; Gaussian, point-mass and two-point measures; and an invariant measure that is not σ-finite. No other roadmap, Mathlib or Tau Ceti states it in this generality. There are three small corrections, one of them about untouched text and meant for a separate pull request, and three format notes. None blocks, and nothing is left for a human to decide.

## C01 — The route applies Tau Ceti's uniqueness lemma for sphere measures under a hypothesis that lemma does not take

In the route of 3.4 (lines 326–328), `ν` is invariant under the linear isometries of `E`, "so" `TauCeti.Probability.eq_measure_univ_smul_uniformSphereMeasure` gives `ν = (∫ ‖x‖ dμ) σ`. At the pin that lemma (`Probability/Distributions/Uniform/Sphere/Rotation`) asks for `[SFinite ν]` and an `SMulInvariantMeasure` instance for `unitary (E →L[ℝ] E)` acting on the sphere. It does not take invariance under `E ≃ₗᵢ[ℝ] E`. An implementer has to pass between the two. Tau Ceti's own `smulInvariantMeasure_uniformSphereMeasure` does this through Mathlib's `Unitary.linearIsometryEquiv` and Tau Ceti's `Unitary.linearIsometryEquiv_smul_unitSphere`. The implementer also has to note that `ν` is finite, of mass `∫ ‖x‖ dμ`, and hence s-finite. Would add one clause to the route saying this and the two names to the *Needs:* line. No stated result changes.

## C02 — The pinned Tau Ceti already has the Gaussian case of 3.4, and 3.4 does not say so

`TauCeti.Probability.integral_stdGaussian_of_posHomog` (`Probability/Distributions/Uniform/Sphere/Norm`) states `∫ f d(stdGaussian E) = (∫ r d chi(d, 1)) · ∫ f dσ`. It holds for every positively 1-homogeneous `f` into a real normed space that is measurable on the sphere, with no bound on the sphere. Applied to a real-valued `f` at the pins, it elaborates. The first Check of 3.4 (Gaussian calibration) is a case of it, and so is the case `μ = γ` that the consumer uses. 3.4 itself is not a duplicate: ArithmeticTensorProductFormula 9.2 also applies it to measures with a radial density, which the library does not cover. Would add one sentence to 3.4 naming this declaration as its Gaussian case, with the first moment of `chi(d, 1)` as `∫ ‖x‖ dγ`, so that nobody proves that case a second time.

## C03 — Untouched text: README 1.1, 1.2 and 3.1, and their restatements in `Suggested.lean`, do not record that the pinned Tau Ceti proves them

This remark is for a separate pull request; this one should not change that text. The pinned Tau Ceti has all three items:

- **1.1:** `Set.realSupportFunction` (the same `toReal` of the support function for `innerₗ E`) with `IsCompact.isGreatest_realSupportFunction`, `Set.realSupportFunction_add_of_bddAbove`, `Set.realSupportFunction_smul`, `Set.realSupportFunction_neg` and `Set.abs_realSupportFunction_sub_le_of_subset_closedBall` (`Analysis/Convex/SupportFunction`).
- **1.2:** `Set.widthFunction` with `Set.widthFunction_eq_realSupportFunction_sub`, `Set.widthFunction_nonneg` and `IsCompact.isGreatest_widthFunction_sphere` (`Analysis/Convex/Width`).
- **3.1:** `Set.meanWidth` with `Set.meanWidth_eq_two_mul_integral_realSupportFunction`, `Set.meanWidth_add`, `Set.meanWidth_smul`, `Set.meanWidth_mono`, `Set.meanWidth_image_affineIsometryEquiv` and `Set.meanWidth_nonneg` (`Analysis/Convex/MeanWidth`).

The items carry no *In Tau Ceti:* line, and `Suggested.lean` still states them with `sorry`. The repair would keep each item's statement, add the line naming these declarations, and have `Suggested.lean` use the library's definitions in place of the restated ones.

## N01 — Layer 3's bookkeeping does not mention 3.4

- The Dependencies paragraph of Layer 3 (line 356) has no entry for 3.4.
- The Checks of 3.4 use 3.2 (`m₃ = 1/2` and the uniform law of `⟪e, u⟫`), which its *Needs:* line does not list.
- The "From Tau Ceti" list (lines 690–709) does not name `TauCeti.Probability.eq_measure_univ_smul_uniformSphereMeasure`.

Two appended sentences would close all three: "3.4: Tau Ceti, Mathlib (and 3.2 for the Checks)." at the end of line 356, and the declaration at the end of the first item of "From Tau Ceti".

## N02 — In the statement of 3.4 (lines 318–320), one sentence uses `f` for two objects

It is both the linear isometry (`μ.map f = μ` for every `f : E ≃ₗᵢ[ℝ] E`) and the homogeneous function. The Lean calls the isometry `T`; the README would do the same.

## N03 — Nothing in 3.4 ties it to the support function or the mean width, so a reader of Layer 3 cannot see why it is in that layer

Would add a Check from 3.4 and 3.1: for nonempty compact `K`, `f = h_K` and the standard Gaussian, `∫ h_K dγ = ½ (∫ ‖x‖ dγ) · meanWidth K`. For the cube `[−1, 1]³` both sides are `3√(2/π) ≈ 2.393654`.

## Verified sound

| statement | instances tried | values computed (left / right) | result | change |
|---|---|---|---|---|
| 3.4, `d = 0` | `E = {0}`, any invariant `μ` (also `∞·δ₀`) | `0` (`f 0 = 0`) / `0 · 0` (`∫‖x‖ = 0`, `σ = 0`) | holds | none |
| 3.4, `d = 1` | `μ = δ₁ + δ₋₁`, `f = x⁺` | `1` / `2 · ½ = 1` | holds | none |
| 3.4, `d = 1` | `μ = δ₂ + δ₋₂`, `f = x⁺`; total-mass variant | `2` / `4 · ½ = 2`; variant `2 · ½ = 1` | holds; variant fails, as the Check says | none |
| 3.4, `d = 3` | standard Gaussian, `f = ⟪e, x⟫⁺` | `1/√(2π) = 0.398942` / `1.595769 · 0.25 = 0.398942` | holds | none |
| 3.4, `d = 3` | standard Gaussian, `f = abs ⟪v, x⟫` | `√(2/π)‖v‖ = 0.797885‖v‖` / `1.595769 · 0.5 ‖v‖` | holds | none |
| 3.4 without invariance | `μ = δ_e`, `d = 3`, `f = ⟪e, x⟫⁺` | `1` / `1 · 0.25` | fails, as the Check says | none |
| 3.4, invariant, not σ-finite | `μ = ∞·δ₀` | `∫‖x‖ = 0`; `0` / `0` | holds; σ-finiteness not needed | none |
| 3.4, `d = 2` | `μ = σ` on the circle, `f = h` of `[−1, 1]²` | `4/π = 1.27324` / `1 · 4/π`; agrees with 3.3's `8/π` | holds | none |
| 3.4, Lean signature | `#check`; one-tactic probe | binders match README; `simp` no progress, `rfl` fails | not padding | none |
| 3.4, route input | Tau Ceti uniqueness lemma at pin | needs `SFinite ν` and unitary-group invariance; `ν` finite, mass `∫‖x‖dμ` | bridge unnamed | C01 |
| Gaussian case at pin | `integral_stdGaussian_of_posHomog`, real `f` | elaborates; constant = first moment of `chi(d, 1)` | special case already in library | C02 |
| 3.2, cited by the Checks | `d = 3` | `m₃ = Γ(3/2)/(√π Γ(2)) = 0.5`; `E abs(t)` on uniform `[−1, 1]` `= 0.5` | agree | N01 |
| 1.1, 1.2, 3.1 vs pin (untouched) | ball of radius `r` | README `2r`; `Set.meanWidth_closedBall` `2r` | realised by library | C03 |
| Proposed Check | cube `[−1, 1]³`, Gaussian | `3√(2/π) = 2.393654` / `½ · 1.595769 · 3 = 2.393654` | holds | N03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4 | Tau Ceti `TauCeti.Probability.uniformSphereMeasure` | yes (`…/Sphere/Basic`) | yes | measure on the sphere subtype |
| 3.4 | Tau Ceti `TauCeti.Probability.eq_measure_univ_smul_uniformSphereMeasure` | yes (`…/Sphere/Rotation`) | yes, with unitary-group invariance and s-finiteness | C01 |
| 3.4 | Mathlib `MeasureTheory.Measure.map`, `MeasureTheory.Measure.withDensity` | yes | yes | none |
| 3.4 | another roadmap | none cited | n/a | its consumer, ArithmeticTensorProductFormula 9.2, cites §3.4, which exists as cited |

- Source locators: 3.4 carries none. BoroczkyFodorHug2024, eq. (1), p. 3 (BoroczkyFodorHug2024 line 90–97), states the Gaussian case by polar coordinates; its venue, Math. Ann. 393 (2025) 271–316, was checked against the publisher's DOI record 10.1007/s00208-025-03228-0.
- Library declarations opened at the pin: 7 (the two uniform-sphere declarations above, `integral_stdGaussian_of_posHomog`, `Unitary.linearIsometryEquiv_smul_unitSphere`, Mathlib `Unitary.linearIsometryEquiv`, and the Tau Ceti `Set.realSupportFunction`, `Set.widthFunction` and `Set.meanWidth` files).
- Duplication by object: searched all roadmaps on main and at the open heads. StandardDistributions §12.1 has the Gaussian polar law and LatticePackingsAndPerfectForms §5.1 has the invariance of the sphere measures; neither states 3.4. Mathlib's polar decomposition covers additive Haar measure only.
- Overlap check: read IntegralGeometryOfConvexBodies, Isoperimetry and IsotropicConvexBodies (main) and SpectralPointsOfPlacedTensors (open); searched BodiesOfConstantWidth, IlluminationAndCoveringByHomothets, GeometricMeasureTheory and TotalCurvatureAndFaryMilnor for the object of 3.4; nothing shared.
- Merge-base comparison: no layer or item removed or retitled; the 48 lines are all insertions; no file outside the pull request's own folders changes.
- Automatic checks: dependency check `depcheck: 104 roadmaps, 470 edges, 0 problem(s)`; section check `sections: 0 finding(s) against c3f1592440b9`; elaboration of `Suggested.lean`: 13 `sorry` warnings and nothing else; a rerun of all the checks gave only the false positive named below.
- Downstream use: ArithmeticTensorProductFormula 9.2(i), 5 clauses. Borel measure on `Site` → 3.4 with `E := EuclideanSpace ℝ (Fin 3)`. Invariance → `hμ`. `∫ ‖x‖ dμ < ∞` → `hint`. `f` Borel, 1-homogeneous, bounded on the sphere → `hf`, `hhom`, `hbdd`. `σ` → Tau Ceti `uniformSphereMeasure`.
- Filed text: none found.

Scope (step 0 for the change): 3.4 relates Gaussian and spherical averages of homogeneous functions, the relation behind Gaussian mean width. Böröczky–Fodor–Hug state its Gaussian case as their eq. (1), p. 3, and the general form is the same polar-coordinates computation for any rotation-invariant measure. It is no lemma of the contributor's own.

Source independence: changed passages only; 7 passages (the statement, route and four Checks of 3.4, and its Lean docstring) compared with 1 source (BoroczkyFodorHug2024, p. 3, the polar-coordinates passage), no shared wording. Largest share of the README's locators: Ghomi2016 and Resnikoff2015, 2 of 6 each. Arrangement not compared, since no layer was added, removed or reordered.

Research link: 5.1 is the Schechtman–Schmuckenschläger and Barthe cube bound in the form of Böröczky–Fodor–Hug (Math. Ann. 2025), Theorem 1.1(ii). The new 3.4 generalises their relation (1) between the Gaussian ℓ-norm and the mean width. Rests on the README's References and BoroczkyFodorHug2024 pp. 3–4.

Scope: mainstream mathematics — classical convex and integral geometry. Rogers–Shephard, Arch. Math. 8 (1957), as the README cites it; Böröczky–Fodor–Hug, Math. Ann. 393 (2025), venue checked against the publisher's DOI record; their eq. (1), p. 3, is the Gaussian case of the new 3.4. No cited work is by the pull request's author.

## Not verifiable

- Rogers–Shephard 1957 (Arch. Math. 8): venue taken from the README, not opened; outside the change.

Automatic checks set aside as false positives: a rerun of the checks that did not name the pull request's other folders reported the new ArithmeticTensorProductFormula folder, including its `metadata.toml`, as a change outside this roadmap; that folder is the pull request's own new roadmap, with a review of its own.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
