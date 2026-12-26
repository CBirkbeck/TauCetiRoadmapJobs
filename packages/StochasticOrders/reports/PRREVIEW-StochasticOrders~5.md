# Review of StochasticOrders (pull request #9330 at 3e066a8)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 46 changed lines since `6ec999d`. The change is a supplier addition: a new §4.6 at the end of Layer 4, which says that two laws on `ℝ` with finite `n`-th moments and equal degree-`n` stop-loss transforms are equal, together with its Lean signature. I checked its statement, proof route, Checks and declaration by computation, elaboration and a one-tactic probe, and compared them with the refereed source that carries the argument. Accepted: there are no findings and no small corrections. One format note, which does not block, points to a Tau Ceti lemma that the second route could name. Nothing is left for a human to decide beyond the usual note that Shaked–Shanthikumar could not be read.

## N01 — The identity behind the second route of 4.6 is already in the pinned Tau Ceti

The second route of 4.6 (README lines 581–584) needs `∫ max (x − t) 0 dμ = ∫_(0,∞) μ((t + s, ∞)) ds`, whose right derivative at `t` is `−μ((t, ∞))` by right continuity of the survival function. The pin proves that identity as `MeasureTheory.Integrable.integral_max_sub_zero_eq_integral_measureReal_Ioi` (`TauCeti/MeasureTheory/Integral/LayerCake.lean`), for any measure under which `max (x − t) 0` is integrable. The route could name it beside the Mathlib lemma it already cites.

## Previous findings

- None. The previous review had no finding and no small correction. Its one format note, on naming the Tau Ceti Cauchy lemma in the supplier contracts, concerns text this change does not touch, and it still stands.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 4.6, `eq_of_integral_max_sub_pow_eq`: point masses | `δ_0` against `δ_1`, `n = 2`, `t = 0` | `Φ_2(0) = 0` against `1` | the transforms differ, consistent with determination | none |
| 4.6: `N(0, 1)` against Rademacher, `n = 2` | `t = 0` and `t = 1` | `1/2 = 1/2` at `0`; at `1`, `2Φ̄(1) − φ(1) = 0.0753398` (quadrature agrees) against `0` | different laws are separated at `t = 1` | none |
| 4.6: `n = 0`, excluded | any law | `∫ max (x − t) 0 ^ 0 ∂μ = 1` on both sides (Lean `simp` closes it) | false at `n = 0`; `1 ≤ n` is needed and present | none |
| 4.6: moment hypothesis | Cauchy laws of scale `1` and `2` | `∫_0^R x/(π(1+x²)) dx = ln(1+R²)/(2π) → ∞`; Bochner integrals `0 = 0` at every `t` | false without moments; the hypothesis is present | none |
| 4.6 at `n = 1` against 4.1 | `δ_1` against the uniform law on `{0, 2}` | `Φ_1(1) = 0` against `1/2` | reduces to antisymmetry of the increasing convex order; agrees with the Checks of 4.5 | none |
| Route: `Φ_k′ = −k·Φ_(k−1)`, `k ≥ 2` | `N(0, 1)`, `k = 2` | `Φ_2 = (1+t²)Φ̄ − tφ`, so `Φ_2′ = 2tΦ̄ − 2φ = −2Φ_1`; at `t = 0` both sides are `−0.79788` | true | none |
| Route: domination | `s ∈ [t − 1, t + 1]` | `k(x − s)₊^(k−1) ≤ k(|x| + |t| + 1)^(k−1)`, integrable from the `(k − 1)`-th moment | true; it is the derivative bound the Mathlib lemma asks for | none |
| Second route: right derivative of `Φ_1` | `δ_2` at `t = 1` and `t = 2` | `−1 = −δ_2((1,∞))`; at `2` the right derivative is `0 = −δ_2((2,∞))` (left `−1`) | true; the open interval is right | none |
| Check: derivative rule at `δ_2` | `t = 1` | `Φ_2′(1) = −2(2 − 1) = −2`; `−2·Φ_1(1) = −2` | true | none |
| Check: one threshold does not suffice | values of row 2 | `2·0.158655 − 0.241971 = 0.075339` exactly; true value `0.0753398` | true; the `≈` covers the rounding | none |
| Consumer use, `n = 2` (ExtractionOfGaussianFlags 2.6, Remark) | `t = −a`; `N(0, σ²)` at `a = 0` | `E max(σX, 0)² = σ²/2`, as that roadmap's htail value | matches its supplier-contract line for §4.6 | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.6 | (this roadmap) 4.1 | yes, at the head and on main | yes: the stop-loss form for integrable laws and antisymmetry (a prose target) | integrability follows from the `n`-th moment, `n ≥ 1` |
| 4.6 | Mathlib `hasDerivAt_integral_of_dominated_loc_of_deriv_le` | yes, at the pin | yes: differentiation under the integral with a local bound on the derivative | root namespace |

- Source locators checked against the text: the diff adds no locator to the README. To settle the scope and research lines I read Denuit–Lefèvre–Shaked (1998) at Thm 3.3 (identity (6), p. 593) and Prop 3.8 (p. 595).
- Library declarations opened at the pin: 3. They are Mathlib `hasDerivAt_integral_of_dominated_loc_of_deriv_le` (`Mathlib/Analysis/Calculus/ParametricIntegral.lean`), and Tau Ceti `MeasureTheory.Integrable.max_sub_zero` and `MeasureTheory.Integrable.integral_max_sub_zero_eq_integral_measureReal_Ioi` (`TauCeti/MeasureTheory/Integral/LayerCake.lean`). Neither library states the degree-`n` determination.
- Cross-roadmap citations: 4.6 cites none. The consumer cites §4.6 in the *Needs:* line and Remark of its 2.6, in its Dependencies and in its supplier contracts. Each of these is 4.6 at `n = 2`.
- Checks: the dependency check gives `depcheck: 162 roadmaps, 852 edges, 0 problem(s)`, and the section check gives `sections: 0 finding(s) against 6ec999dcf20b`. All automatic checks passed, the supplier-gap check included. No unit's fingerprint changes. Nothing changes outside the pull request's three folders. `core = true` with `math.PR` is right.
- Elaboration: exit code 0, 51 `sorry` warnings (one more than on main), no error. On a copy of the file, `#check` of the new theorem prints the README's binders: two probability measures, `1 ≤ n`, `Integrable (|x| ^ n)` under each, equality at every `t`, and conclusion `μ = ν`. Its binders are all its own, so no section `variable` is lost.
- One-tactic probe: `simp_all` makes no progress, and `ext` leaves `μ s = ν s`. `rfl` confirms that `max (x - t) 0 ^ n` parses as `(max (x - t) 0) ^ n`. The statement is not padding.
- Record and placement: the merge-base README's five layers stand, with no layer or item removed, renumbered or retitled. 4.6 follows the Checks of 4.5, the last unit of Layer 4, and no earlier text mentions `4.6`. The description's sentence on the addition matches the head.
- Filed text: none found.

Downstream use: ExtractionOfGaussianFlags 2.6 (Remark): squared hinges determine a law with finite second moment. 4 clauses: law on `ℝ` → `IsProbabilityMeasure`; finite second moment → `Integrable (|x| ^ 2)` (4.6 at `n = 2`); equal `∫ max(x + a, 0)² dμ` for every `a` → hypothesis `h` at `t = −a`; `μ = ν` → `eq_of_integral_max_sub_pow_eq` (4.6).

Overlap check: read MeansMajorizationAndDiscreteInequalities, AgeingClassesAndCoherentSystems, MathematicalStatisticsFoundations and RiskMeasures on main, StandardDistributions §1.13 as this pull request adds it, and StochasticOrders at the head of the other open revision that changes it (it merges cleanly and adds no 4.6). Only the degree-one case is shared: MeansMajorizationAndDiscreteInequalities §6.1 (owner of the convex order) gives it in passing, as the reason for antisymmetry, and 4.1 here has antisymmetry, which 4.6 cites rather than restates. StandardDistributions §1.13 owns the hinge moments' norm properties, a different statement. Nothing states the degree-`n` result.

Source independence: changed passages only. I compared 4 passages (the statement, the proof route and the Checks of 4.6, and the docstring of its theorem) with 1 source, Denuit–Lefèvre–Shaked (1998), Thm 3.3 and Prop 3.8. No wording is shared: 4.6 differentiates `Φ_k` step by step, where the paper integrates survival functions iteratively. Largest share: Shaked–Shanthikumar, 53 of 64 locator citations in the layers, none added by the diff. The diff adds, removes and reorders no layer, so the arrangement was not compared.

Research link: 4.6 is the determination step behind the s-convex orders of Denuit, Lefèvre and Shaked (1998). Identity (6), in the proof of their Thm 3.3, writes the degree-(s−1) stop-loss transform as an iterated survival integral, and the proof of their Prop 3.8 differentiates it back. The roadmap's headlines are Shaked–Shanthikumar's (2007) and Marshall–Olkin–Arnold's (2011). This line rests on the README and that paper.

Scope: mainstream mathematics — headlines in Shaked–Shanthikumar, Stochastic Orders (Springer, 2007) and Marshall–Olkin–Arnold, Inequalities (Springer, 2nd ed. 2011), venues from Springer's product pages; the added 4.6 is the determination step of Denuit–Lefèvre–Shaked, Math. Inequal. Appl. 1(4) (1998) 585–613, Thm 3.3 (6) and Prop 3.8, venue read on its first page.

The field is probability. No cited author matches the pull request's author. The lowest rung is close to the library: Tau Ceti already has the degree-one stop-loss layer-cake formula and the usual order on the line.

## Not verifiable

- The seeded sample (1.2, 1.3, 2.3, 3.1–3.5, 4.1, 4.3, 4.5, 5.1–5.4): no sampled section is changed or affected by the change. Their locators are into Shaked–Shanthikumar, Marshall–Olkin–Arnold, Rachev–Rüschendorf and Liggett, for which no legal copy was found. The README flags no locator as unverified.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Not tested: Shaked–Shanthikumar, which carries most of the README's locators, could not be read. The new 4.6 cites no source, so its wording was compared only with Denuit–Lefèvre–Shaked (1998), read on the publisher's open host.
