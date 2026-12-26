# Review of StochasticOrders (pull request #9330 at 3e066a8)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 46 changed lines since `6ec999d`. The change is a supplier addition: a new §4.6 at the end of Layer 4 (two laws on `ℝ` with finite `n`-th moments, `n ≥ 1`, and equal degree-`n` stop-loss transforms at every threshold are equal) with its Lean signature. I recomputed its statement, proof route and three Checks, elaborated the file, ran a one-tactic probe on the new theorem, and resolved its needs and the consumer's citations of it. Accepted: no findings and no small corrections; one format note, not blocking. For a human: the sources could not be read this round.

## N01 — The identity behind the second route of 4.6 is already in the pinned Tau Ceti

The second route of 4.6 (README lines 581–584) rests on `∫ max (x − t) 0 dμ = ∫_(0,∞) μ((t + s, ∞)) ds`, from which the right derivative `−μ((t, ∞))` follows by right continuity of the survival function. The pin proves that identity as `MeasureTheory.Integrable.integral_max_sub_zero_eq_integral_measureReal_Ioi` (`TauCeti/MeasureTheory/Integral/LayerCake.lean`), under integrability of `max (x − t) 0`. The route could name it beside the Mathlib lemma it already cites.

## Previous findings

- None: the previous review, of this same head, had no finding and no small correction. Its one format note is N01 above, which still stands.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 4.6, `eq_of_integral_max_sub_pow_eq` | `δ_0` against `δ_1`, `n = 2`, `t = 0` | `Φ_2(0) = 0` against `1` | distinct laws are separated; consistent | none |
| 4.6 at `n = 0` (excluded) | any two probability laws | integrand `max (x − t) 0 ^ 0 = 1`, both sides `1` (`simp` closes it in Lean) | false at `n = 0`; `1 ≤ n` is in the README and the signature | none |
| 4.6 without moments | Cauchy laws of scales 1 and 2 | `(x − t)₊^n ∼ x^n` against density `∼ 1/x²`: not integrable for `n ≥ 1`; Bochner integrals `0 = 0` at every `t` | false without the moment hypothesis, which is present | none |
| 4.6 at `n = 1` against 4.1 | `δ_1` against uniform on `{0, 2}` | `Φ_1(1) = 0` against `1/2` | reduces to antisymmetry of the increasing convex order; agrees with the Checks of 4.5 | none |
| Route: `Φ_k′ = −k·Φ_(k−1)`, `2 ≤ k ≤ n` | `N(0, 1)`, `k = 2` | `Φ_2 = (1+t²)Φ̄ − tφ`, `Φ_2′ = 2tΦ̄ − 2φ`; `−2Φ_1 = −2(φ − tΦ̄)`: equal | true; `(x − t)₊^k` is C¹ in `t` only for `k ≥ 2`, as stated | none |
| Route: domination | `s ∈ [t − 1, t + 1]` | `k(x − s)₊^(k−1) ≤ k(|x| + |t| + 1)^(k−1)`; integrable as `k − 1 ≤ n` on a probability law | true; the bound the Mathlib lemma asks for | none |
| Second route: right derivative of `Φ_1` | `δ_2` at `t = 1` and `t = 2` | `Φ_1 = (2 − t)₊`: at `1`, `−1 = −δ_2((1,∞))`; at `2`, right derivative `0 = −δ_2((2,∞))`, left `−1` | true; the open interval and "right" are both needed and both written | none |
| Check: one threshold does not suffice | `N(0,1)` and Rademacher, `t = 0, 1` | at `0`: `1/2` and `(1/2)·1² = 1/2`; at `1`: `2·0.158655 − 0.241971 = 0.075339` and `0` | true | none |
| Check: derivative rule at `δ_2` | `t = 1` | `Φ_2′(1) = −2(2 − 1) = −2`; `−2·Φ_1(1) = −2·1` | true | none |
| Check: moment hypothesis needed | row 3 | as row 3 | true | none |
| Consumer use (ExtractionOfGaussianFlags 2.6, Remark) | `n = 2`, `t = −a` | `∫ max (x + a) 0 ^ 2 dμ` is `Φ_2(−a)`; `a` ranging over `ℝ` gives every `t` | 4.6 at `n = 2` states what the Remark uses | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.6 | (this roadmap) 4.1 | yes, at the head and at the merge base | yes: the stop-loss form for integrable laws, and antisymmetry on integrable laws | integrability follows from the `n`-th moment, `n ≥ 1`, on a probability law |
| 4.6 | Mathlib `hasDerivAt_integral_of_dominated_loc_of_deriv_le` | yes, at the pin | yes: differentiation under the integral sign with a local bound on the derivative | root namespace, `Mathlib/Analysis/Calculus/ParametricIntegral.lean` |

- Source locators checked against the text: 0. The diff adds no locator and no source; 4.6 derives its statement from 4.1 and the Mathlib lemma, and the derivation is written out in its route.
- Library declarations opened at the pin: 2. Mathlib `hasDerivAt_integral_of_dominated_loc_of_deriv_le` (`Mathlib/Analysis/Calculus/ParametricIntegral.lean`) and Tau Ceti `integral_max_sub_zero_eq_integral_measureReal_Ioi` (`TauCeti/MeasureTheory/Integral/LayerCake.lean`). A search of both pins for the powered hinge integrand found no degree-`n` determination statement.
- Cross-roadmap citations resolved: 4.6 cites no other roadmap. ExtractionOfGaussianFlags cites §4.6 in the *Needs:* line and Remark of its 2.6, in its Layer 2 Dependencies, in its scope list and in its supplier contracts; each is 4.6 at `n = 2`.
- Checks: the dependency check prints `depcheck: 169 roadmaps, 953 edges, 0 problem(s)`; the section check prints `sections: 0 finding(s) against 6ec999dcf20b`. Every automatic check passed, the supplier-gap check included. No unit's fingerprint changes. Nothing changes outside the pull request's three folders. `metadata.toml` is unchanged (`math.PR`, `core = true`).
- Elaboration: exit code 0, 51 `sorry` warnings, no error. The new theorem stands after the namespace's `end` under its fully qualified name, with all binders in its own signature, so no section variable can be lost; they are the README's: two probability measures, `1 ≤ n`, `Integrable (|x| ^ n)` under each, equality at every `t`, conclusion `μ = ν`.
- One-tactic probe: `simp_all` makes no progress and `exact?` finds no library lemma; `rfl` confirms that `max (x - t) 0 ^ n` is `(max (x - t) 0) ^ n`. Not padding.
- Record and placement: the five layers of the merge-base README stand, nothing removed or renumbered (46 insertions, 0 deletions). 4.6 follows the Checks of 4.5, the last unit of Layer 4, as a `###` heading like it; no older line mentions `4.6`. The change adds no list line. The description's sentence on this addition ("the determination of a law on the line by its stop-loss transforms of one degree n ≥ 1 (StochasticOrders §4.6, with its Lean signature)") matches the head.
- Filed text: none found.

Downstream use: ExtractionOfGaussianFlags 2.6 (Remark), squared hinges determine a law with finite second moment, 4 clauses: law on `ℝ` → `IsProbabilityMeasure`; finite second moment → `Integrable (|x| ^ 2)` (4.6 at `n = 2`); equal `∫ max (x + a) 0 ^ 2` for every `a` → the hypothesis at `t = −a`; `μ = ν` → `eq_of_integral_max_sub_pow_eq` (4.6).

Overlap check: read MeansMajorizationAndDiscreteInequalities, AgeingClassesAndCoherentSystems and MathematicalStatisticsFoundations on main, RiskMeasures on main, StandardDistributions §1.13 as this pull request adds it, and StochasticOrders at the head of the other open revision that changes it (it merges cleanly and has no 4.6). Shared: only the degree-one case, which MeansMajorizationAndDiscreteInequalities §6.1 (owner of the convex order) gives as the reason for antisymmetry and which 4.1 here carries; 4.6 cites 4.1 and does not restate it. StandardDistributions §1.13 owns the hinge moments themselves, a different statement. No roadmap, open or on main, states the degree-`n` determination.

Source independence: changed passages only. 4 passages of 4.6 (statement, proof route, Checks, docstring) cite no source, and none could be set beside a source this round: 0 sources read. Largest share: Shaked–Shanthikumar, 53 of 64 locator citations in the layers, none added by the diff, not read. The diff adds, removes and reorders no layer, so the arrangement was not compared.

Research link: per the README and its references, the headline targets are the stochastic-order theorems of Shaked–Shanthikumar (2007) and Marshall–Olkin–Arnold (2011), used by MathematicalStatisticsFoundations (monotone likelihood ratio) and RiskMeasures (stop-loss order). The added 4.6 is the determination behind higher-degree stop-loss orders, used by ExtractionOfGaussianFlags 2.6. Rests on the README.

Scope: mainstream mathematics — headlines in Shaked–Shanthikumar, Stochastic Orders (Springer, 2007) and Marshall–Olkin–Arnold, Inequalities (Springer, 2nd ed. 2011), venues from Springer's product pages; the added 4.6 is the determination step of Denuit–Lefèvre–Shaked, Math. Inequal. Appl. 1(4) (1998) 585–613, Thm 3.3 (6) and Prop 3.8, venue read on its first page.

## Not verifiable

- The seeded sample other than 4.6 (1.2, 2.1–2.3, 3.2, 3.3, 4.1–4.5, 5.1, 5.2, 5.4): none of these sections is changed or affected by the change, and their locators point into Springer monographs (Shaked–Shanthikumar, Marshall–Olkin–Arnold, Rachev–Rüschendorf, Liggett) that were not read. The README flags no locator as unverified.
- Denuit–Lefèvre–Shaked (1998), which the previous review read and the `Scope:` line (carried from it) names: the sources service found no legal copy this round (the journal's landing page is on a host it does not classify), so its Thm 3.3 and Prop 3.8 were not reopened. Nothing in 4.6 cites it.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Not tested: Shaked–Shanthikumar, which carries most of the README's locators, could not be read; the new 4.6 cites no source, and its wording was compared with none this round.
