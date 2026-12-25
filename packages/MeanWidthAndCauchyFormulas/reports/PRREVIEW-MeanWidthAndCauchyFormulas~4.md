# Review of MeanWidthAndCauchyFormulas (pull request #7719 at f8019b2)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 48 changed lines since `c3f1592`. The change adds §3.4 (the integral of a measurable, positively 1-homogeneous function, bounded on the sphere, against a measure invariant under the linear isometries with finite first absolute moment, equals that moment times the spherical average) and its declaration at the end of `Suggested.lean`. Accepted: the statement, the route, the four Checks and the Lean signature were recomputed in dimensions 0 to 3 and hold, and no roadmap, Mathlib or Tau Ceti states the result in this generality. The head is the one the previous review read; that review had no finding, and its three small corrections (one about untouched text, for a separate pull request) and three format notes still apply. None blocks, and nothing is left for a human to decide.

## C01 — The route applies Tau Ceti's uniqueness lemma for sphere measures under a hypothesis that lemma does not take

In the route of 3.4 (lines 326–328), `ν` is invariant under the linear isometries of `E`, "so" `TauCeti.Probability.eq_measure_univ_smul_uniformSphereMeasure` gives `ν = (∫ ‖x‖ dμ) σ`. At the pin that lemma (`Probability/Distributions/Uniform/Sphere/Rotation`) takes `[SFinite ν]` and an instance `SMulInvariantMeasure (unitary (E →L[ℝ] E)) (sphere 0 1) ν`, not invariance under `E ≃ₗᵢ[ℝ] E`, so an implementer has to pass between the two. Tau Ceti's own `smulInvariantMeasure_uniformSphereMeasure` in the same file shows how: through Mathlib's `Unitary.linearIsometryEquiv` and Tau Ceti's `Unitary.linearIsometryEquiv_smul_unitSphere` (`Geometry/Sphere/Unitary`). The s-finiteness holds because `ν` is finite, of mass `∫ ‖x‖ dμ`. Would add one clause to the route saying this, and the two names to the *Needs:* line. No stated result changes.

## C02 — The pinned Tau Ceti already has the Gaussian case of 3.4, and 3.4 does not say so

`TauCeti.Probability.integral_stdGaussian_of_posHomog` (`Probability/Distributions/Uniform/Sphere/Norm`) states `∫ f d(stdGaussian E) = (∫ r d chiMeasure(finrank E, 1)) • ∫ f dσ` for every positively 1-homogeneous `f` into a real normed space that is a.e. strongly measurable on the sphere, with no bound on the sphere. Applied to a measurable real-valued `f` with the homogeneity hypothesis of 3.4 it elaborates at the pins. The first Check of 3.4 is a case of it, and so is the case `μ = γ` that the consumer uses. 3.4 is not a duplicate: ArithmeticTensorProductFormula 9.2 also applies it to measures with a radial density, which the library does not cover. Would add one sentence to 3.4 naming this declaration as its Gaussian case, with the first moment of the chi law as `∫ ‖x‖ dγ`, so that nobody proves that case a second time.

## C03 — Untouched text: README 1.1, 1.2 and 3.1, and their restatements in `Suggested.lean`, do not record that the pinned Tau Ceti has them

This remark is for a separate pull request; this one should leave that text alone. The pinned Tau Ceti has `Set.realSupportFunction` (`Analysis/Convex/SupportFunction`), `Set.widthFunction` with `Set.widthFunction_eq_realSupportFunction_sub` (`Analysis/Convex/Width`), and `Set.meanWidth` with `Set.meanWidth_eq_two_mul_integral_realSupportFunction`, `Set.meanWidth_add` and `Set.meanWidth_closedBall` (`Analysis/Convex/MeanWidth`). The README has no *In Tau Ceti:* line on these items, and `Suggested.lean` (lines 53–76) still defines and states them anew. The repair would keep each item's statement, add the line naming the declarations that realise it, and have `Suggested.lean` use the library's definitions in place of the restated ones.

## N01 — Layer 3's bookkeeping does not mention 3.4

The Dependencies paragraph of Layer 3 (line 356) stops at 3.3; the Checks of 3.4 use 3.2 (`m₃ = 1/2`, the uniform law of `⟪e, u⟫`), which its *Needs:* line does not list; and the "From Tau Ceti" list does not name `TauCeti.Probability.eq_measure_univ_smul_uniformSphereMeasure`. Two appended sentences would close all three: "3.4: Tau Ceti, Mathlib (and 3.2 for the Checks)." at the end of line 356, and the declaration at the end of the first item of "From Tau Ceti".

## N02 — In the statement of 3.4 (lines 318–320), one sentence uses `f` for two objects

It is the linear isometry (`μ.map f = μ` for every `f : E ≃ₗᵢ[ℝ] E`) and the homogeneous function. The Lean calls the isometry `T`; the README would do the same.

## N03 — Nothing in 3.4 ties it to the support function or the mean width, so a reader of Layer 3 cannot see why it stands in that layer

Would add a Check from 3.4 and 3.1: for nonempty compact `K`, `f = h_K` and the standard Gaussian, `∫ h_K dγ = ½ (∫ ‖x‖ dγ) · meanWidth K`; for the cube `[−1, 1]³` both sides are `3√(2/π) ≈ 2.393654`.

## Verified sound

Previous review (same head): no finding to repair; its C01–C03 and N01–N03 are unrepaired and restated above.

| statement | instances tried | values computed (left / right) | result | change |
|---|---|---|---|---|
| 3.4, `d = 0` | `E = {0}`, any `μ` | `f 0 = 2 f 0` so `0` / `0 · 0` (sphere empty, `σ = 0`) | holds | none |
| 3.4, `d = 1` | `μ = δ₁ + δ₋₁`, `f = x⁺` | `1` / `2 · ½ = 1` | holds | none |
| 3.4, `d = 1`, mass variant | `μ = δ₂ + δ₋₂`, `f = x⁺` | `2` / `4 · ½ = 2`; variant `2 · ½ = 1` | holds; variant fails, as the Check says | none |
| 3.4, `d = 3` | Gaussian, `f = ⟪e, x⟫⁺` | `1/√(2π) = 0.398942` / `1.595769 · ¼ = 0.398942` | holds | none |
| 3.4, `d = 3` | Gaussian, `f = abs ⟪v, x⟫` | `√(2/π)‖v‖ = 0.797885‖v‖` / `1.595769 · ½ ‖v‖` | holds | none |
| 3.4 without invariance | `μ = δ_e`, `d = 3`, `f = ⟪e, x⟫⁺` | `1` / `1 · ¼` | fails, as the Check says | none |
| 3.4, `d = 2` | `μ = σ` on the circle, `f = h` of `[−1, 1]²` | `4/π = 1.27324` / `1 · 4/π`; half of 3.3's `8/π` | holds | none |
| 3.4, not σ-finite | `μ = ∞·δ₀` | `∫‖x‖ = 0`, `0` / `0` | holds | none |
| 3.4, route | `ν` = image of `‖x‖μ` on `x ≠ 0` | mass `∫‖x‖dμ`; `∫ f dμ = ∫ ‖x‖ f(x/‖x‖) dμ = ∫ f dν` | sound; lemma's hypotheses differ | C01 |
| 3.4, Lean signature | `#check`; `simp`, `rfl`, `infer_instance` | binders match README, none lost; all three tactics fail | not padding | none |
| Gaussian case at pin | `integral_stdGaussian_of_posHomog`, real measurable `f` | elaborates; constant is first moment of chi law, `2√(2/π)` at `d = 3` | special case in library | C02 |
| 3.2, cited by Checks | `d = 3` | `m₃ = Γ(3/2)/(√π Γ(2)) = ½`; mean of `abs t` on uniform `[−1, 1]` `= ½` | agree | N01 |
| Proposed Check | cube `[−1, 1]³`, Gaussian | `3√(2/π) = 2.393654` / `½ · 1.595769 · 3` | holds | N03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4 | Tau Ceti `TauCeti.Probability.uniformSphereMeasure` | yes (`…/Sphere/Basic`) | yes | measure on the sphere subtype; zero in dimension 0 |
| 3.4 | Tau Ceti `TauCeti.Probability.eq_measure_univ_smul_uniformSphereMeasure` | yes (`…/Sphere/Rotation`) | yes, under unitary-group invariance and s-finiteness | C01 |
| 3.4 | Mathlib `MeasureTheory.Measure.map`, `MeasureTheory.Measure.withDensity` | yes | yes | none |
| 3.4 | another roadmap | none cited | n/a | its consumer ArithmeticTensorProductFormula 9.2 cites §3.4, which exists as cited |

- Source locators: 3.4 carries none (derived from its *Needs:*). BoroczkyFodorHug2024 eq. (1), p. 3 (BoroczkyFodorHug2024 lines 90–94) read: the Gaussian case by polar coordinates, with `ℓ(B) = √2 Γ((n+1)/2)/Γ(n/2)`, equal to `2√(2/π)` at `n = 3`.
- Library declarations opened at the pin: 9 (`uniformSphereMeasure`, `eq_measure_univ_smul_uniformSphereMeasure`, `smulInvariantMeasure_uniformSphereMeasure`, `integral_stdGaussian_of_posHomog`, `Unitary.linearIsometryEquiv_smul_unitSphere`, `chiMeasure`, `Set.realSupportFunction`, `Set.widthFunction`, `Set.meanWidth`).
- Duplication by object: roadmaps on main and at the open heads searched for positively homogeneous integrands against invariant measures; StandardDistributions §12.1 has the invariance of the sphere law, Isoperimetry cites polar integration for Lebesgue measure; none states 3.4. Mathlib's polar decomposition (`HaarToSphere`) is for additive Haar measure.
- Overlap check: read IntegralGeometryOfConvexBodies, Isoperimetry, IsotropicConvexBodies and StandardDistributions (main); nothing shared. The other open pull request that changes this folder merges cleanly with this head.
- Merge-base comparison: 48 insertions, no deletion; no layer or item removed or retitled; numbering of 3.1–3.3 untouched; 3.4 stands after 3.3, before Examples. No file changes outside the pull request's own folders and record.
- Automatic checks: dependency check `depcheck: 127 roadmaps, 590 edges, 0 problem(s)`; section check `sections: 0 finding(s) against c3f1592440b9`; citation-sign check `signs: 0 problem(s)`; elaboration of `Suggested.lean`: 13 `sorry` warnings and nothing else.
- Downstream use: ArithmeticTensorProductFormula 9.2(i), 5 clauses: Borel measure on the site space → 3.4 with `E` three-dimensional; invariance → `hμ`; `∫ ‖x‖ dμ < ∞` → `hint`; `f` Borel, 1-homogeneous, bounded on the sphere → `hf`, `hhom`, `hbdd`; `σ` → Tau Ceti `uniformSphereMeasure`. Pull request text: its sentence on this folder (§3.4 and the declaration appended, nothing else changed) agrees with the head.
- Filed text: none found.

Source independence: changed passages only; 7 passages (the statement, route and four Checks of 3.4, and its Lean docstring) compared with 1 source (BoroczkyFodorHug2024, p. 3), none shared. Largest share of the README's locators: Ghomi2016 and Resnikoff2015, 2 of 6 each. Arrangement not compared: no layer added, removed or reordered.

Research link: 5.1 is the Schechtman–Schmuckenschläger and Barthe cube bound in the form of Böröczky–Fodor–Hug (2024), Theorem 1.1(ii). The new 3.4 generalises their relation (1) between the Gaussian ℓ-norm and the mean width. Rests on the README's References and BoroczkyFodorHug2024 p. 3.

Scope: mainstream mathematics — classical convex and integral geometry. Rogers–Shephard, Arch. Math. 8 (1957), as the README cites it; Böröczky–Fodor–Hug, Math. Ann. 393 (2025), venue checked against the publisher's DOI record; their eq. (1), p. 3, is the Gaussian case of the new 3.4. No cited work is by the pull request's author.

## Not verifiable

- Rogers–Shephard 1957 (Arch. Math. 8): venue taken from the README, not opened; outside the change.
- The venue of Böröczky–Fodor–Hug was not fetched again in this round; the text read is the arXiv version (v1).

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
