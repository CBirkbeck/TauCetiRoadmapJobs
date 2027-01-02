# Repair of the design of PositiveHermiteInterpolation, round 2

Review settled: `REV-DESIGN-PositiveHermiteInterpolation` (one finding F01, small corrections C01–C03, format note N01). Files changed: `packages/PositiveHermiteInterpolation/design/README.md` and `packages/PositiveHermiteInterpolation/design/plan.json`. `sources.toml` is unchanged: no new source is cited.

## F01 (P2) — applied

The finding holds. 1.1(f) makes 𝓔_a(J; V) Fréchet only for complete V, and the last Check of 1.1 is the counterexample (constant functions along a Cauchy sequence in V that has no limit). Change in the second paragraph of the Summary: "the bounded families form a Fréchet space" → "for complete V the bounded families form a Fréchet space".

Same error elsewhere: `## Exact supplier contracts`, From AutomorphicSpectralTheory, "Applied in 1.1(e) to 𝓔_a(J; V), which is complete by 1.1(f)" → "… to 𝓔_a(J; V) for complete V, which is then complete by 1.1(f)". In plan.json, the `what` of that supplier now ends "applied to E_a(J;V) for complete V". The other mentions (1.1(e), 1.1(f), Scope and ownership, the plan's 1.1f entry, the plan's summary) already assume complete V or make no claim of completeness.

## Small corrections and the format note

All were verified and applied. None is disputed.

- **C01.** This is true: 1.1(a) and the Conventions define f̂ only for f : ℝ → ℂ, and 1.1(d) states holomorphy for complex families. Summary: "for a > 0 their transforms f̂(z) = … are holomorphic" → "for a > 0 the transforms f̂(z) = … of scalar families are holomorphic". A real family is read as complex and stays bounded in 𝓔_a (1.1(b), the rule for continuous linear maps).
- **C02.** This is true. At the Mathlib pin, `Mathlib/MeasureTheory/Measure/Lebesgue/EqHaar.lean` has `theorem addHaar_sphere [Nontrivial E] (x : E) (r : ℝ)` at line 530 and `theorem addHaar_sphere_of_ne_zero (x : E) {r : ℝ} (hr : r ≠ 0)` at line 522. Both sit under the variables `[FiniteDimensional ℝ E] (μ : Measure E) [IsAddHaarMeasure μ]` (line 229). The name changed in three places:
  - the route of 2.5, which now says "null because s ≠ 0 (`MeasureTheory.Measure.addHaar_sphere_of_ne_zero`, with no nontriviality hypothesis on the space)";
  - the *Needs:* line of 2.5;
  - the Integration bullet of `### From Mathlib`, where the new name carries its hypothesis.

  In plan.json, the prerequisite `mathlib:MeasureTheory.Measure.addHaar_sphere` of the 2.5(c) entry became `mathlib:MeasureTheory.Measure.addHaar_sphere_of_ne_zero`. The README and the plan cite the sphere lemma nowhere else.
- **C03.** This is true: the routes show it. One sentence was added to the Dependencies paragraph of Layer 1. It says:
  - (a) uses ProbabilisticAndMetricNumberTheoryPartII §2.5 only to name the transform;
  - (b), (c) and (f) use no roadmap;
  - (d) uses ProbabilisticAndMetricNumberTheoryPartII §2.5 and MellinTransformOnWeightedSpaces §1.2, or the dominated-integral lemmas of Tau Ceti its route names;
  - (e) uses AutomorphicSpectralTheory §0.12 with (f), and the bounds of (d).

  The section number and the *Needs:* line are unchanged. The sentence also names the dependency of (e) on (d): continuity of f ↦ f̂_j^(k)(iy) uses the derivative formula and the bounds of (d). The review's list left that out.
- **N01.** Applied: one clause was added to the comparisons in `## Scope and ownership`. It describes Tau Ceti's `TauCeti.IsSmoothExpDecay` (`TauCeti/Analysis/MellinTransform/NormalizedContinuation.lean`, line 82 at the pin) as smoothness on [0, ∞) with each derivative within [0, ∞) O(e^(−ct)) at +∞ for some c > 0 depending on the order, and calls it a half-line notion with no weight at −∞, no fixed rate and no seminorms, another notion than 𝓔_a. The Tau Ceti corkscrew lemmas, the comparison before it, are named only in that section too, so the clause goes there alone.

## Questions for the author, and For the human reviewers

These are not findings, and nothing was changed for them. The nine roadmaps named as end goal and consumers (LeadingTermsOfLFunctionsOfAbelianVarieties and the eight family parts) come from the filed text. The Summary and `## Downstream consumers` carry them as filed (the brief's rule on citations as filed). Whether to reword "the parts … that use this one include" until one of them exists is left to the human reviewers.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Summary: for complete V, 𝓔_a(J; V) is Fréchet | V = ℝ, a = 0, one label; J = ∅; a = −1 with e^x; V = finitely supported sequences with the sup norm, v_n = (1, 1/2, …, 1/n, 0, …) | 1.1(f) applies to the first three: ‖g‖_(a,0) = 0 forces g = 0, countably many seminorms; J = ∅ gives the space {0}; ‖e^x‖_(−1,0) = 1. Incomplete V: ‖v_n − v_m‖_(0,k) = 1/(min(n, m) + 1) → 0, and the candidate limit (1/i)_i is not finitely supported, so the sentence says nothing there | true, agrees with 1.1(f) and the 1.1 Check | F01 |
| Summary: for a > 0, f̂ of scalar families is holomorphic on \|Re z\| < a | f = 1/cosh, a = 1; f = 1/(1 + x²), a = 0 | f̂(z) = π/cos(πz/2) is holomorphic on \|Re z\| < 1, with poles at ±1; at a = 0, f̂ = π e^(−\|Im z\|) on iℝ and 0 off it, holomorphic at no point of iℝ (Check of 1.4), so a > 0 is needed | true, agrees with 1.1(d) | C01 |
| 2.5 route: the sphere \|x − y\| = s is null | E = 0, s = 1/4; E = ℝ, s = 1; r = 0 not needed | E = 0: the sphere of radius 1/4 is empty, measure 0, and `addHaar_sphere` does not apply (the space is not nontrivial) while `addHaar_sphere_of_ne_zero` applies with r = 1/4 ≠ 0. E = ℝ: the sphere is {x − 1, x + 1}, of Lebesgue measure 0. s > 0 gives r ≠ 0 | the cited lemma covers every case of 2.5(c) | C02 |
| Contract: 𝓔_a(J; V) complete for complete V | as the first row | as the first row | true | F01 pattern |
| Layer 1 Dependencies: which clause needs which supplier | routes of (a)–(f) read clause by clause | (a) names `TauCeti.HasLaplace` and ProbabilisticAndMetricNumberTheoryPartII §2.5; (b) uses `ContinuousLinearMap.norm_iteratedFDeriv_le_of_bilinear`, `MeasureTheory.eLpNorm_smul_le_mul_eLpNorm`, `iteratedDeriv_comp_const_mul`; (c) uses `Real.smoothTransition` and its Tau Ceti lemmas plus (b); (d) uses the holomorphy bullet and Mellin adapter of §2.5 and the logarithm rule of §1.2, or `TauCeti.analyticOnNhd_integral_of_dominated`; (e) uses §0.12, (f) and, for continuity of f ↦ f̂_j^(k)(iy), the majorant \|x\|^k e^(−a\|x\|) of (d); (f) uses the `WithSeminorms` lemmas and `hasDerivAt_of_tendstoLocallyUniformlyOn` | matches the routes | C03 |
| Scope: `TauCeti.IsSmoothExpDecay` is another notion than 𝓔_a | f = 1/cosh; f = e^(−x) | 1/cosh: each derivative O(e^(−t)) at +∞, and it lies in 𝓔_1, so both hold. e^(−x): IsSmoothExpDecay holds with c = 1 for every order, but e^(a\|x\|)e^(−x) is bounded only for a ≤ −1 (look at x → −∞), so it lies in no 𝓔_a with a > −1 | the notions differ, as stated | N01 |

No Check or worked example uses an object whose definition changed. The changes are wording, a lemma name and comparisons, so nothing needed recomputing.

## Checks

Dependency check:

    candidate: PositiveHermiteInterpolation is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
    depcheck: 160 roadmaps, 1122 edges, 0 problem(s)

There is no UPWARD line and no CYCLE line.

Section check:

    sections: 0 finding(s) against c36cd47df887 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Citations (`roadmaps resolve` on the README): no cross-roadmap citation and no Lean name is found nowhere. I checked the library names this round adds by hand at the pins, since the tool does not check names outside TauCetiRoadmap here:

- `MeasureTheory.Measure.addHaar_sphere_of_ne_zero`, Mathlib `Mathlib/MeasureTheory/Measure/Lebesgue/EqHaar.lean`, line 522;
- `TauCeti.IsSmoothExpDecay`, Tau Ceti `TauCeti/Analysis/MellinTransform/NormalizedContinuation.lean`, line 82.

Other notes:

- **`Suggested.lean`:** there is none at the design stage, so there was nothing to `#check` and nothing to elaborate.
- **Gate failures:** none were listed for this round.
- **Sources:** no source was fetched and `needs-references.toml` was not written.

## Anything the maintainer should know

- No name that other roadmaps cite changed. No section id, layer or target name changed.
- **Ownership against open pull requests:** no new construction was added, so there was nothing new to check.
- **The library past the pin:** the review lists `TauCeti/Analysis/MellinTransform/` on the library's main branch, whose `MellinDeriv.lean` it did not open. This round changes nothing that depends on it, so I did not open it either. It may supply, once the pin moves, the derivative formula that 1.1(d) takes from MellinTransformOnWeightedSpaces §1.2.

## Beyond the filed text

- A comparison clause in `## Scope and ownership` contrasting `TauCeti.IsSmoothExpDecay` with 𝓔_a.
- A sentence in the Dependencies paragraph of Layer 1 saying which clauses of 1.1 use which supplier section.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §1 (exponential decay: definitions, rules, cutoffs, transforms, limits) | 1.1 | same: no statement changed; only the Layer 1 Dependencies paragraph gained a sentence, and the contract on AutomorphicSpectralTheory §0.12 now says "for complete V", as filed §1(e) has it |
| §5 (smooth majorants) | 2.5 | same: no statement changed; the route and *Needs:* line now cite `MeasureTheory.Measure.addHaar_sphere_of_ne_zero` for the null sphere the filed route uses |

The end goal of the Summary is unchanged.
