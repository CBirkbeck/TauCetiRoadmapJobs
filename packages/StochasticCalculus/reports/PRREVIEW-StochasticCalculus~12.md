# Review of StochasticCalculus (pull request #6444 at 2f4ea7a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 51 changed lines since `c85dc90`. The change is one supplier addition, §8.4 (full support of Wiener measure) at the end of Layer 8, with its theorem `brownian_fullSupport` appended to `Suggested.lean`. I checked the statement, the route, the three Checks and the Lean signature, with computed values. The statement is true and is stated in this roadmap's generality, the Lean type matches the README, the file elaborates with `sorry` as its only warning, and no roadmap, Mathlib or Tau Ceti already states the result. Accepted with four small corrections and no format notes: one sentence of the route reads as if the explicit lower bound carried over to every tube; the bridge map is attributed to §1.4, which does not contain it; Layer 8's Dependencies leave out the new need on Layer 6; and the description does not mention the new Lean theorem. Nothing is left for a human to decide beyond one fact noted at the end.

## C01 — The route says the Cameron–Martin density "carries this bound" to every tube, but only positivity carries over, not the displayed lower bound

In the route of §8.4, line 2779, the sentence "The strictly positive Cameron–Martin density of §8.2 and §8.3 carries this bound to every tube … around a Cameron–Martin path h" follows the display `P(sup over [0, T] of |B| < ε) ≥ (½(1 − 4P(B_δ ≥ ε/4)))^⌈T/δ⌉ > 0`. Read literally, it claims the same explicit bound for every tube. That is false. Take T = 1, ε = 1, δ = 1/16 (the values of the second Check) and h(t) = 10t. Then `P(sup over [0,1] of |B − h| < 1) ≤ P(9 < B₁ < 11) ≈ 1.1·10⁻¹⁹`, while the displayed bound is `(½·0.365)^16 ≈ 1.5·10⁻¹²`. The argument needs only positivity: a strictly positive density sends sets of positive measure to sets of positive measure. "carries this positivity to every tube" (or "makes every tube … have positive measure as well") would say what is meant.

## C02 — The bridge map is attributed to §1.4, which specifies the bridge by its law and does not contain the map

The route, line 2783, speaks of "the continuous map ω ↦ (t ↦ ω(t) − tω(1)) of §1.4", and the *Needs:* line, line 2797, lists "§1.4 (the bridge map)". §1.4 lists Brownian bridges among the transformations and specifies "the bridge law/covariance and conditional endpoint kernel" with covariance `min(s,t)−st/T`. It names no such map and does not identify the bridge law as an image of Wiener measure. The pinned Tau Ceti has both: `TauCeti.standardBrownianBridgePath` (the continuous map `ω ↦ (t ↦ ω t − t ω 1)` from `C(ℝ≥0, ℝ)` to `C(unitInterval, ℝ)`) and `TauCeti.standardBrownianBridgeMeasure`, defined as the image of `TauCeti.wienerMeasure` under it, in `TauCeti/Probability/BrownianMotion/Bridge/Standard.lean`. That is the law the consumer KPZUniversalityClassDictionary §2.1 uses. Naming these two declarations in the sentence and the *Needs:* line, and keeping §1.4 for the bridge law if you want to, would give the step a provider an implementer can find.

## C03 — Layer 8's Dependencies leave out Layer 6, which §8.4 now needs

The Dependencies paragraph of Layer 8, line 2806, still names only Layers 0.0, 1 and 3 and §8.1. §8.4's *Needs:* line cites §6.1 and §6.2, so a reader who goes by the layer order would schedule Layer 8 before Layer 6. No cycle arises: Layer 6's Dependencies do not mention Layer 8. There are two repairs, and both are open to you. You could append a sentence to that paragraph saying that §8.4 also needs §6.1 and §6.2. Or you could cite the pinned declarations that already provide both steps, and then §8.4 waits on no part of Layer 6:
- the restart at deterministic times is Mathlib's weak Markov property, `ProbabilityTheory.IsPreBrownianReal.indepFun_shift` with `ProbabilityTheory.IsBrownianReal.shift` (`Mathlib/Probability/BrownianMotion/Basic.lean`), whereas §6.1's subject is the strong Markov property at stopping times;
- the reflection identity for a > 0 is Tau Ceti's `ProbabilityTheory.IsBrownianReal.measure_exists_le_ge` (`TauCeti/Probability/BrownianMotion/Reflection.lean`);
- the symmetry B ↦ −B is Mathlib's `ProbabilityTheory.IsBrownianReal.neg`.

## C04 — The description says nothing else in the supplier folder changes, but `Suggested.lean` also gains a theorem

The description says "Supplier additions: `TauCetiRoadmap/StochasticCalculus` (new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)". The head adds one section and also appends the theorem `TauCetiRoadmap.StochasticCalculus.brownian_fullSupport` to `TauCetiRoadmap/StochasticCalculus/Suggested.lean`. A correct sentence would be: "Supplier additions: `TauCetiRoadmap/StochasticCalculus`: §8.4 (full support of Wiener measure) at the end of Layer 8, with its theorem `brownian_fullSupport` appended to its `Suggested.lean`; nothing else in that folder changes."

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §8.4 headline: open U ∋ ω, ω(0)=0 ⇒ W(U) > 0 | U = {sup over [0,1] of \|ω\| < 1} ∋ 0 | W(U) ≥ (0.18269)^16 = 1.54·10⁻¹² > 0 | true | none |
| same, hypothesis ω(0)=0 | U = {ω(0) > 1}, open, nonempty | W(U) = 0 because ω(0)=0 a.s.; the hypothesis is needed | true (Check 1) | none |
| support equals {ω(0)=0} | S₀ = ev₀⁻¹{0} | ev₀ continuous ⇒ S₀ closed; W(S₀)=1 (Tau Ceti `ae_eval_zero_wienerMeasure`) | true | none |
| reflection step of the route | ε=1, δ=1/16 | P(sup over [0,δ] of \|B\| ≥ ¼) ≤ 2·2·P(N≥1) = 0.6346 < 1 | true | none |
| sign-against-position step | induction on grid values x_j | x_j ∈ (−ε/4, ε/4) at every grid time; between grid times \|B\| < ε/2 < 3ε/4 | true (stated bounds loose) | none |
| product bound and Check 2 | ε=T=1, δ=1/16, ⌈T/δ⌉=16 | P(N≥1)=0.15866, 4·0.15866=0.6346, ½(1−0.6346)=0.18269, ^16 = 1.54·10⁻¹² | true | none |
| "carries this bound to every tube" | h(t)=10t, T=ε=1 | P(sup\|B−h\|<1) ≤ P(9<B₁<11) ≈ 1.1·10⁻¹⁹ < 1.54·10⁻¹² | literal reading false; positivity true | C01 |
| CM transfer of positivity | law of B−h = D·law of B, D>0 | μ_B(A)>0 ⇒ ∫_A D dμ_B > 0 | true | none |
| neighbourhood contains a tube | ℝ≥0 σ-compact, [0,T] cofinal | basic nbhd {sup over [0,T] of \|η−ω\|<ε'}; polygonal h with sup\|h−ω\|<ε'/2 | true | none |
| bridge map onto paths vanishing at 0 and 1 | η(0)=η(1)=0, extend by 0 after 1 | image of the extension is η − t·0 = η | true | C02 (provider) |
| bridge covariance vs §1.4 | s,t ∈ [0,1] | Cov(ω(s)−sω(1), ω(t)−tω(1)) = min(s,t) − st − st + st = min(s,t) − st = §1.4 at T=1 | true | none |
| Check 3 | sup over [0,1] of \|ω\| < ε/2 | \|ω(t)−tω(1)\| ≤ ε/2 + t·ε/2 < ε; X(1) = ω(1)−ω(1) = 0 ⇒ {X(1)>0} null | true | none |
| degenerate T = 0 | tube {\|ω(0)\| < ε} | W-measure 1 > 0, consistent | true | none |
| Lean `brownian_fullSupport` vs README | `#check @` | ∀ W [IsProbabilityMeasure W], IsBrownianReal (ω ↦ ω t) W → IsOpen U → ω ∈ U → ω 0 = 0 → 0 < W U; Borel σ-algebra of compact-open (Mathlib `ContinuousMap.measurableSpace`) | matches | none |
| one-tactic probe | `simp`, `positivity`, `IsOpen.measure_pos` | all fail (no progress; positivity fails; no `IsOpenPosMeasure W` instance) | not padding | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.4 | StochasticCalculus §1.2 | yes | yes: Wiener measure on `C(ℝ≥0, ℝ)`, restriction consistency | own section |
| §8.4 | StochasticCalculus §1.4 | yes | partly: bridge law and sign symmetry, not the bridge map | C02 |
| §8.4 | StochasticCalculus §6.1 | yes | yes: deterministic-time independent increments inside the restart proof | C03: also pinned in Mathlib |
| §8.4 | StochasticCalculus §6.2 | yes | yes: P(∃s≤t, B_s≥a) = 2P(B_t≥a), a>0 | realised by Tau Ceti |
| §8.4 | StochasticCalculus §8.2 | yes | yes: strictly positive pushforward density for Cameron–Martin shifts | own section |
| §8.4 | StochasticCalculus §8.3 | yes | yes: polygonal interpolation, uniform approximation, equivalence from strict positivity | own section |

- Downstream use: KPZUniversalityClassDictionary §2.1, positivity of the acceptance probability, 4 clauses: standard bridge law → Tau Ceti `TauCeti.standardBrownianBridgeMeasure`; full support of Wiener measure → §8.4 `brownian_fullSupport` with W = `TauCeti.wienerMeasure` (hypothesis from `TauCeti.isBrownianReal_eval_wienerMeasure`); bridge map continuous and onto the paths vanishing at both ends → §8.4 route (with `TauCeti.standardBrownianBridgePath`); finite products of full-support laws → KPZ's own argument.
- Source locators checked against the text: 5 (Lalley Proposition 4, (32), p. 16; Mörters–Peres Theorem 1.9 p. 13, Corollary 1.11 p. 14, Theorem 1.38 p. 25, Remark 1.43). The sampled targets outside the change (0.1, 0.2, 0.6, 2.1, 2.4, 4.2, 4.3, 5.1, 5.3, 5.5, 6.7, 9.6, 10.3) were not reviewed, because this review covers only the change.
- Library declarations opened at the pins: Mathlib `IsBrownianReal`, `IsPreBrownianReal`, `IsPreBrownianReal.indepFun_shift`, `IsBrownianReal.shift`, `IsBrownianReal.neg` (Probability/BrownianMotion/Basic.lean), `ContinuousMap.measurableSpace` (MeasureTheory/Constructions/BorelSpace/ContinuousMap.lean); Tau Ceti `wienerMeasure`, `eq_wienerMeasure_iff_isBrownianReal`, `ae_eval_zero_wienerMeasure` (Probability/BrownianMotion/WienerMeasure.lean), `standardBrownianBridgePath`, `standardBrownianBridgeMeasure` (Bridge/Standard.lean), `IsBrownianReal.measure_exists_le_ge` (Reflection.lean). No support or open-set positivity result for Wiener or bridge measure exists in either library.
- Cross-roadmap citations: §8.4 cites no other roadmap. The consumer's four citations of §8.4 (KPZUniversalityClassDictionary lines 273, 281, 1264, 1346) resolve to the head and use what §8.4 states.
- Numbering: id 8.4 was free and unmentioned in the README at the merge base; the change is 51 insertions and no deletions, so no existing unit moves; main has not changed this folder since the merge base.
- Automatic checks: all passed. Dependency check: 32 roadmaps, 121 edges, 0 problems (no UPWARD or CYCLE line).
- Elaboration of `Suggested.lean`: exit 0, 41 `sorry` warnings and no other message. `#check @brownian_fullSupport` matches the README statement; no binder lost.
- Overlap check: read GeneralTheoryOfProcesses and SemimartingaleIntegration (open, one pull request), BanachValuedMartingales, LevyProcesses, PointProcesses, FinancialMathematics, PositiveSelfSimilarMarkovProcesses, BayesianInverseProblemsAndGaussianPriors, EquivalenceOfGaussianMeasuresAndInfillAsymptotics, YoungIntegrationAndRoughPaths (which lists the support theorem for rough paths as beyond its scope); nothing shared with §8.4, and GeneralTheoryOfProcesses names this roadmap as owner of Wiener measure. Two other open pull requests change this roadmap; both heads merge cleanly with this one, and the larger keeps every heading and adds no §8.4.

Source independence: changed passages only; 5 passages of §8.4 (the statement, the two route paragraphs, the three Checks, the Lean docstring) compared with 2 sources (Mörters–Peres §1.4 including Theorem 1.38 and Remark 1.43; Lalley §4, Proposition 4), none shared; §8.4 cites no source; largest share of the README's locators: the MATH5695 outline notes ("the source", about 40 mentions; waived, not readable), then Karatzas–Shreve (27; uncertified); arrangement not compared, since the change adds, removes or reorders no layer.

Research link: §8.4 is the support fact that KPZUniversalityClassDictionary §2.1 uses to make the Brownian Gibbs property of Corwin–Hammond (2014) well defined; it rests on this roadmap's Cameron–Martin layer (Hairer 2009, §4; Mörters–Peres, Theorem 1.38). The line rests on the README and the KPZ README.

## Not verifiable

- Karatzas–Shreve §2.8, cited in §6.2 on which §8.4 relies: recorded as uncertified, not read; the reflection identity was checked in Lalley instead.

## Source issues

- none

## For the human reviewers

- Not tested: the source with the largest share of the README's locators, the MATH5695 outline notes (waived), could not be read; the changed passages (§8.4) were not compared with it, and §8.4 does not cite it.
