# FIX-RT-RestrictionToSynchronizedIntervals~1

Repair of red-team round 1 (passes a and b) of `packages/RestrictionToSynchronizedIntervals`. The two reviews raise one finding (pass a, F01, P1); pass b raises the same point as its small correction C02, and both raise C01. Each review item has its own section below, overlapping ones together. The small corrections and format notes that I applied get sections too, so the reasoning is on record.

## RT-RestrictionToSynchronizedIntervals~1a/F01, RT-RestrictionToSynchronizedIntervals~1b/C02 (P1) — applied

Old: the CATZeroSpaces §3.5 unit (`additions/penalised-barycentres-ordered-field.md`) bounded each bracket "by Reshetnyak's inequality … (the section on metrics with values in an ordered field at the end of Layer 1, its clause (ii))", and its *Needs:* line cited that section. New: the route derives Reshetnyak's inequality from the unit's own hypotheses, and the *Needs:* line reads "Mathlib `le_of_forall_pos_le_add`".

Verification. CATZeroSpaces on main ends Layer 1 at §1.3, which states Reshetnyak's inequality for real CAT(0) pseudometric spaces only. The ordered-field section is a planned addition in the accepted design of HyperfiniteLengthCategoriesPartVI (plan entry `ordered-field-reshetnyak-quadrilateral`). That folder has no README, no `additions.json` and no unit, so the citation by description matches no heading in the supplier that the unit is applied to. The finding holds.

Repair: the reviewer's first repair. I recomputed the derivation. For four points, with dⱼₖ = d(aⱼ, aₖ):
- **Degenerate case.** If d₁₂ = 0 or d₃₄ = 0, the triangle inequality gives d₁₃ = d₂₃, d₁₄ = d₂₄ (or d₁₃ = d₁₄, d₂₃ = d₂₄), and the inequality is an equality.
- **Setup.** Otherwise put η = d₁₂/(d₁₂ + d₃₄) ∈ (0, 1) and q = p_η(a₂, a₄). Then d₁₃² ≤ (u + v)² ≤ u²/η + v²/(1 − η), where u = d(a₁, q) and v = d(q, a₃). The gap between the last two is (u(1 − η) − vη)²/(η(1 − η)) ≥ 0.
- **CAT(0) step.** The hypothesis at z = a₁ and at z = a₃ gives d₁₃² ≤ ((1 − η)/η)d₁₂² + d₁₄² + d₂₃² + (η/(1 − η))d₃₄² − d₂₄².
- **Conclusion.** With this η the first and fourth terms are each d₁₂d₃₄, so d₁₃² + d₂₄² ≤ d₁₄² + d₂₃² + 2d₁₂d₃₄.
- **Use.** The unit applies this at (b′, b, xᵢ, x′ᵢ), which gives the bracket bound 2d(b, b′)d(xᵢ, x′ᵢ).

The unit now names the route of CATZeroSpaces §1.3 as the same argument with a geodesic point (a comparison only, in prose). It also has a new Check that computes the inequality on ℝ (below).

Same pattern elsewhere:
- README `## Scope and ownership`: the sentence "The first rests on Reshetnyak's inequality …, from the section … that HyperfiniteLengthCategoriesPartVI adds at the end of CATZeroSpaces Layer 1" now says that the route derives the inequality from the CAT(0) inequality and the triangle inequality, as CATZeroSpaces §1.3 does with geodesic segments.
- README `## Exact supplier contracts`: the third bullet under `### From TauCetiRoadmap.CATZeroSpaces`, which described that Layer 1 section, is deleted.
- 0.23(b) needed no change: it lists the unit's hypotheses (pseudometric, CAT(0) points, convex L, W = 1), and those now suffice for both conclusions, as the route shows.
- No other section cites a section that does not exist. The GraphConnectivityAndFlows unit cites §4.1 (on main), `TauCeti.IsSubmodular` and `TauCeti.IsSubmodular.isMinOn_sup_inf` (`TauCeti/Order/Lattice/Submodular.lean`, lines 117 and 133 at the pin).

## RT-RestrictionToSynchronizedIntervals~1a/C01, RT-RestrictionToSynchronizedIntervals~1b/C01 — applied

Deleted `PairLawCone.IsStableUpdate.norm_le` from `Suggested.lean`, with its clause in the module docstring. Removed its backticked name from README 0.22(a), where the statement stays in prose. Removed "norm" from the Conventions bullet "Formal statements".

The claim checks out. In a scratch file, `simpa [normTest, hU.map_zero] using hU.dist_le X fun _ => C.zero` proves the statement, with a local copy of the norm definition. So it follows in one step from the structure's fields.

Same pattern: with `norm_le` gone, the definition `PairLawCone.norm` was used by no declaration. A definition that no headline needs is not kept, so I deleted it too. I also removed it from the docstring's list of derived operations and from the README's list "`PairLawCone.zero`, …, `PairLawCone.owe`". `norm` as mathematics stays in the README (Notation; 0.19(b); 0.22(a)). The other theorems are not one-step: `isStableUpdate_of_isBest`, `shift_eq` and `owe_le` need (unique), (trace), (order), (contraction) or the route of 0.22(a).

## RT-RestrictionToSynchronizedIntervals~1a/C02 — applied

Old route of the zero-loss clause of 2.6(c): "0.22(b) with τ = res t, which lies in [0, 1]". New: "the weights of two(t) in Layer 0 are (1 − τ, τ, 0) with τ = res t, which lies in [0, 1] (2.3(b)); a weight 0 removes its term from fid, so fid(two(t), X, ·) is the fidelity of (X_1, X_2) with the weights (1 − τ, τ), and 0.22(b) for (X_1, X_2) gives that (seg(X_1, X_2, τ), 0) is best for the zero tariff."

Same pattern: no other route applies 0.22(b), or any other two-index statement, to Pin.

## RT-RestrictionToSynchronizedIntervals~1a/N01 — applied

`penalisedBarycentre_gap` → `penalizedBarycenter_gap` and `penalisedBarycentre_dist_le` → `penalizedBarycenter_dist_le`. The renaming is in `additions/penalised-barycentres-ordered-field.lean` (both declarations and the cross-reference in a docstring) and in the unit's two "Prove" sentences. CATZeroSpaces' own names write `Barycenter` (`exists_isFrechetBarycenter_two`). The unit's title, its slug and this README's prose keep "penalised barycentres". No roadmap on main or in an open pull request, and no board package, uses the old names.

## RT-RestrictionToSynchronizedIntervals~1b/C03 — applied

The comparison in 2.5 now cites the id. Old: "the statement on ε-maximisers … that VerticalFluxReductionPartII plans to add at the end of GraphConnectivityAndFlows Layer 4, which keeps …". New: "… plans to add at the end of GraphConnectivityAndFlows Layer 4 and applies in VerticalFluxReductionPartII §4.12; that statement keeps …".

This restores the filed citation "VerticalFluxReductionPartII §12", following the family numbering to §4.12. That section is "Tilted potentials on sectors and their peaks" in the accepted design, and it applies clauses (i) and (ii′) of that addition. The citation is a comparison, not a need: the dependency check gives 169 roadmaps and 961 edges both before and after the change.

## RT-RestrictionToSynchronizedIntervals~1b/C04 — not actionable in this package: the renumbering falls to VerticalFluxReductionPartII

Both texts give their addition to GraphConnectivityAndFlows Layer 4 the id 4.5. This roadmap stands at line 636 of `merge-order/ORDER.txt` and VerticalFluxReductionPartII at line 645, so this unit is applied first. By the rule the review quotes ("the second to merge renumbers its addition and its citations"), the renumbering is VerticalFluxReductionPartII's. Nothing here changes.

## RT-RestrictionToSynchronizedIntervals~1b/N01 — applied differently

Old *Needs:* line of 0.23: "CATZeroSpaces Layer 3 (its section on penalised barycentres …); GraphConnectivityAndFlows Layer 4 (its section on monotone minimisers …)". New: "CATZeroSpaces Layer 3 (its section 3.5 on penalised barycentres …); GraphConnectivityAndFlows Layer 4 (its section 4.5 on monotone minimisers …)". The line now names the ids, in a form the section check accepts.

The form the review suggested, "CATZeroSpaces §3.5; GraphConnectivityAndFlows §4.5", was tried first. The section check refused it with two blocking lines, because it reads each supplier as it is on main, where neither section exists yet:
`UNRESOLVED: …/README.md:174: CATZeroSpaces §3.5: mentioned in the README, never defined` and `UNRESOLVED: …/README.md:174: GraphConnectivityAndFlows §4.5: not in the README` (2 findings, exit 1).

The form with the layer and the bare id gives `sections: 0 finding(s)` and `depcheck: 169 roadmaps, 961 edges, 0 problem(s)`. The `§` ids stay where they already were: the statement of 0.23, the Dependencies of Layer 0, Scope and the supplier contracts. Once the units are in the suppliers, the Needs line can take the `§` form.

## RT-RestrictionToSynchronizedIntervals~1b/N02 — applied

Layer 1 Dependencies, old: "1.1 uses … HyperfiniteLengthCategoriesPartII §1.2; …". New: "… HyperfiniteLengthCategoriesPartII §§1.2 and 2.6; …". 1.1(b), 1.1(c) and the route of (c) use R_g, val and res. In the accepted design of HyperfiniteLengthCategoriesPartII, §2.6 is "The residue field and the residue map".

## RT-RestrictionToSynchronizedIntervals~1b/N03 — applied

In the CATZeroSpaces unit, the two "Prove `…`" statements are now paragraphs, as in CATZeroSpaces 3.2 and 3.4. In the GraphConnectivityAndFlows unit, "The target of this section" and the *Needs:* line now come before **Checks.**, as in GraphConnectivityAndFlows 4.1–4.4. Each block was moved whole; no wording changed.

## Citations touched by this repair

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| CATZeroSpaces 3.5 (unit) | Mathlib `le_of_forall_pos_le_add` | yes, at the pin: the additive form of `le_of_forall_one_lt_le_mul`, `Mathlib/Algebra/Order/Monoid/Unbundled/ExistsOfLE.lean` (line 76) | yes: a linearly and densely ordered field has `ExistsAddOfLE` and `AddLeftReflectLT` | the only need left in the unit |
| CATZeroSpaces 3.5 (unit) | CATZeroSpaces 1.3 (comparison, in prose) | yes, on main | the same route with a geodesic point | not a need |
| 1.1 (Dependencies) | HyperfiniteLengthCategoriesPartII §2.6 | yes, accepted design | yes: the residue field R_g, val and res | N02 |
| 2.5 (comparison) | VerticalFluxReductionPartII §4.12 | yes, accepted design | yes: it applies the tilted-maximiser addition | not a need; depcheck unchanged |
| Scope and ownership | CATZeroSpaces §1.3 | yes, on main | yes: Reshetnyak's inequality by the same route | prose |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Reshetnyak step in the unit's route | ℝ, (a₁, a₂, a₃, a₄) = (0, 1, 3, 2) | d₁₃² + d₂₄² = 9 + 1 = 10; d₁₄² + d₂₃² + 2d₁₂d₃₄ = 4 + 4 + 2 = 10; on ℝ the difference is 2(a₁ − a₂)(a₄ − a₃) = 2 | equality; without the cross term, 10 ≤ 8 is false | added as a Check of the unit |
| same, degenerate | d₁₂ = 0; d₃₄ = 0; d ≡ 0 | d₂₃² + d₂₄² = d₂₄² + d₂₃²; d₁₄² + d₂₃² = d₁₄² + d₂₃²; 0 ≤ 0 | equality in each case | none |
| same, plane | ℝ², a = ((0, 0), (3, 4), (3, 0), (0, 4)) | 9 + 9 = 18 ≤ 16 + 16 + 2·5·5 = 82 | holds | none |
| same, the weighted-mean step | u = 1, v = 1, η = 1/2 | (u + v)² = 4 = u²/η + v²/(1 − η) = 2 + 2; gap (u/2 − v/2)²/(1/4) = 0 | equality at u(1 − η) = vη | none |
| unit (ii) after the step | ℝ, weights (1, 1), x = (0, 2), x′ = (0, 4) | W d(b, b′)² = 2 ≤ d(b, b′)·Σ wᵢ d(xᵢ, x′ᵢ) = 1·2; then 2·1 ≤ 2 | equality | none |
| unit (i) | ℝ, L = 0, w = (1/2, 1/2), x = (0, 2) | 1/2 + (y − 1)²/2 = ((y − 1)² + 1)/2 = (y² + (y − 2)²)/4 | equality for every y | none |
| 2.6(c) zero loss, new route sentence | weight-1 object, t with res t = 1/2, X = (c(0), c(2), c(5)) | weights (1/2, 1/2, 0): fid(Y) = (Y²/2 + (Y − 2)²/2)/2, least at Y = 1 = seg(c(0), c(2), 1/2); with weight 1/3 on each, the least point is 7/3 | the zero weight is what removes X₃ | sentence added |
| same, τ = 0 | res t = 0 | weights (1, 0, 0); seg(X₁, X₂, 0) = X₁, fid = 0 | best | none |
| 0.22(a) norm clause, Lean deleted | mean on K, X = (1, −1), w = (1/2, 1/2) | norm U X = 0 ≤ 1 = Σ wᵢ norm Xᵢ | true; one step from `dist_le` and `map_zero` (elaborated) | Lean deleted, README kept |
| 1.1 Dependencies | the route of 1.1(c) | uses res(v(g)ⁿ) and val b g-moderate | HyperfiniteLengthCategoriesPartII §2.6 needed | added |

## Checks run

- **Suggested.lean:** ran `lake env lean packages/RestrictionToSynchronizedIntervals/Suggested.lean` from the content checkout. No errors; 8 warnings "declaration uses `sorry`" (9 before the deletion).
- **`#check @` comparison:** one scratch file held the module, `#check @` for all 21 remaining declarations, and the one-step proof of the deleted `norm_le`. It elaborated with no error. Each elaborated type matches its README statement. The binders of the kept theorems did not change; the only change is the two deletions.
- **CATZeroSpaces unit:** a scratch copy of `TauCetiRoadmap/CATZeroSpaces/Suggested.lean` (main), with `additions/penalised-barycentres-ordered-field.lean` appended after its last line, elaborates. It gives 2 sorry warnings for the two renamed declarations, and their elaborated types are the unit's statements binder for binder.
- **Dependency check:**

      depcheck: 169 roadmaps, 961 edges, 0 problem(s)

  There are no UPWARD or CYCLE lines. The unedited README gives the same count.
- **Section check:**

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (#9330 at 33b19a5); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); GlobalAndLocalRegisters (#9167 at 6b5bb27)
      sections: 0 finding(s) against 4c16294ea457 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

  The unedited README also gives 0 findings. For the version tried for b/N01, see that section.
- No gate failures were listed for this round.

## For the maintainer

- **Changed Lean names.** The CATZeroSpaces unit's declarations are now `TauCetiRoadmap.CATZeroSpaces.penalizedBarycenter_gap` and `TauCetiRoadmap.CATZeroSpaces.penalizedBarycenter_dist_le`. `Suggested.lean` no longer declares `PairLawCone.IsStableUpdate.norm_le` or `PairLawCone.norm`. No roadmap on main or in an open pull request, and no board package, names any of the old names.
- **HyperfiniteLengthCategoriesPartVI.** Its planned addition to CATZeroSpaces Layer 1 (ordered-field Reshetnyak) is no longer an input of this roadmap. The route of CATZeroSpaces §3.5 proves the inequality it uses. When that addition is written, the two texts overlap on Reshetnyak's inequality only as a step in a route.
- **GraphConnectivityAndFlows §4.5.** VerticalFluxReductionPartII's design also uses id 4.5 there. That roadmap comes later in the order, so its package renumbers its addition and its citations.
- **Unchanged files.** `additions.json` (slugs, suppliers, layers, ids and titles), `design/plan.json`, `metadata.toml` and `sources.toml` are unchanged.
- **Pass b's question for the author** (whether the token mint of 3.9(a) agrees with HyperfiniteLengthCategoriesPartV §3.13(a)) is not a finding. I did not reopen it; 3.9 is unchanged.
- **Unchecked areas.** Ownership against open pull requests was checked only for the names this repair changed. Neither review raised a new owner question.

## Beyond the filed text

- The route of CATZeroSpaces §3.5(ii) proves Reshetnyak's inequality for K-valued pseudometrics with CAT(0) points, as a step. Previously it cited it.
- The unit has one new Check: the Reshetnyak step computed on ℝ at (0, 1, 3, 2).
- One new sentence in the route of 2.6(c) reduces the three-weight zero-loss clause to 0.22(b).

## Doubts about the filed text

None new.

## Filed text

| Filed section | In the roadmap | Status |
| --- | --- | --- |
| Addition A1, route of (ii) ("by Reshetnyak's inequality (part (ii) of that addition …)", the addition "to §1.3 for metrics with values in an ordered field, written there by HyperfiniteLengthCategoriesPartVI §6") | CATZeroSpaces §3.5 unit, route of the second statement | corrected: RT-RestrictionToSynchronizedIntervals~1a/F01. The filed citation of a section that no supplier text has is replaced by the derivation from the unit's hypotheses. Statements (i), (ii) and their hypotheses are as filed. |
| Addition A2, remark on "VerticalFluxReductionPartII §12" | 2.5, Comparison | reworded: the filed citation is carried with its id, followed by the family numbering to VerticalFluxReductionPartII §4.12 |
| §5 (c), "d₁ and norm follow" | 0.22(a), 2.5(c) | same in the README. Only the Lean restatement of the norm clause leaves `Suggested.lean` (C01). |
| §6(c), zero-loss clause | 2.6(c) and its route | same statement; the route reworded to reduce it to 0.22(b) through the zero weight |
| §1 | 1.1 | statement untouched; the Layer 1 Dependencies line gains HyperfiniteLengthCategoriesPartII §2.6 |
