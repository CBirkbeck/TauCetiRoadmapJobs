# Review of StochasticCalculus (pull request #6444 at 2f4ea7a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 51 changed lines since `c85dc90`. The change is one supplier addition, §8.4 (full support of Wiener measure) at the end of Layer 8, with the theorem `brownian_fullSupport` appended to `Suggested.lean`; I recomputed the statement, each step of the route, the three Checks and the Lean signature, and searched the pinned libraries and the other roadmaps for an existing owner. The statement is true, the Lean type says what the README says, the file elaborates with `sorry` as its only warning, and nothing already states the result. The head is the one the previous review read: that review had no findings, and its four small corrections are not repaired and are repeated here. Accepted with four small corrections and no format notes, none blocking; nothing is left for a human to decide beyond one fact noted at the end.

## C01 — The route says the Cameron–Martin density "carries this bound" to every tube; only positivity carries over, not the displayed lower bound

In the route of §8.4 (line 2779) the sentence "The strictly positive Cameron–Martin density of §8.2 and §8.3 carries this bound to every tube … around a Cameron–Martin path h" follows directly on the display `P(sup over [0, T] of |B| < ε) ≥ (½(1 − 4P(B_δ ≥ ε/4)))^⌈T/δ⌉ > 0`, so an implementer may read it as the same explicit bound for every tube. That does not hold: with T = ε = 1, δ = 1/16 and h(t) = 10t, `P(sup over [0,1] of |B − h| < 1) ≤ P(B₁ > 9) ≈ 1.1·10⁻¹⁹`, while the displayed bound is `(½·0.3654)^16 ≈ 1.5·10⁻¹²`. The argument needs only that a strictly positive density sends sets of positive measure to sets of positive measure. "carries this positivity to every tube" would say what is meant.

## C02 — The bridge map is attributed to §1.4, which specifies the bridge by its law and does not contain the map

The route (line 2783) speaks of "the continuous map ω ↦ (t ↦ ω(t) − tω(1)) of §1.4", and the *Needs:* line (line 2797) lists "§1.4 (the bridge map)". §1.4 names Brownian bridges among the transformations and asks for "the bridge law/covariance and conditional endpoint kernel", with covariance `min(s,t)−st/T`; it states no such map and does not identify the bridge law as an image of Wiener measure, so the last sentence of the route has no provider a reader can find. The pinned Tau Ceti has both: `TauCeti.standardBrownianBridgePath` (the map `ω ↦ (t ↦ ω t − t ω 1)` from `C(ℝ≥0, ℝ)` to `C(unitInterval, ℝ)`) and `TauCeti.standardBrownianBridgeMeasure`, defined as the image of `TauCeti.wienerMeasure` under it, both in `TauCeti/Probability/BrownianMotion/Bridge/Standard.lean`. Naming these two declarations in the sentence and in the *Needs:* line, and keeping §1.4 for the bridge law, would repair it.

## C03 — Layer 8's Dependencies leave out Layer 6, which §8.4 now needs

The Dependencies paragraph of Layer 8 (line 2806) names Layers 0.0, 1 and 3 and §8.1 only, while §8.4's *Needs:* line cites §6.1 and §6.2; a reader who schedules by the layer paragraphs would not see that Layer 8 now waits on Layer 6. No cycle arises: nothing in Layer 6, including its Dependencies paragraph, mentions Layer 8 or the Cameron–Martin theorem. Either repair would do. A sentence appended to that paragraph could say that §8.4 also needs §6.1 and §6.2. Or §8.4 could cite the pinned declarations that already give its three steps, after which it waits on no part of Layer 6: the restart at a deterministic time is Mathlib's `ProbabilityTheory.IsPreBrownianReal.indepFun_shift` with `ProbabilityTheory.IsBrownianReal.shift`, and the sign symmetry is `ProbabilityTheory.IsBrownianReal.neg` (all in `Mathlib/Probability/BrownianMotion/Basic.lean`); the reflection identity for a > 0 is Tau Ceti's `ProbabilityTheory.IsBrownianReal.measure_exists_le_ge` (`TauCeti/Probability/BrownianMotion/Reflection.lean`).

## C04 — The description says nothing else in the supplier folder changes, but its `Suggested.lean` gains a theorem

The description says "Supplier additions: `TauCetiRoadmap/StochasticCalculus` (new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)". The head adds one section and also appends the theorem `TauCetiRoadmap.StochasticCalculus.brownian_fullSupport` to `TauCetiRoadmap/StochasticCalculus/Suggested.lean`. A sentence that would be right: "Supplier additions: `TauCetiRoadmap/StochasticCalculus`: §8.4 (full support of Wiener measure) at the end of Layer 8, with its theorem `brownian_fullSupport` appended to its `Suggested.lean`; nothing else in that folder changes."

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §8.4 headline: U open, ω ∈ U, ω(0)=0 ⇒ W(U) > 0 | U = {sup over [0,1] of \|ω\| < 1}, ω = 0 | W(U) ≥ 0.18269^16 = 1.54·10⁻¹² > 0 | true | none |
| hypothesis ω(0)=0 | U = {ω(0) > 1}, open, nonempty | W(U) = 0: time-0 coordinate has variance min(0,0)=0, mean 0 | needed (Check 1) | none |
| support equals {ω(0)=0} | S₀ = ev₀⁻¹{0} | ev₀ continuous ⇒ S₀ closed; W(S₀)=1; every point of S₀ in support by headline | true | none |
| existence of δ | δ → 0 | P(B_δ ≥ ε/4) = P(N ≥ ε/(4√δ)) → 0, so 4P < 1 eventually | true | none |
| reflection step | ε=1, δ=1/16 | P(sup over [0,δ] of \|B\| ≥ ¼) ≤ 2·2·P(N≥1) = 0.6346 < 1 | true | none |
| sign step (symmetry B ↦ −B) | A = {stays within ε/4}, A± by end sign | A symmetric, P(A₊)=P(A₋), P(A) ≤ 2P(A₊) ⇒ P(A₊) ≥ ½P(A) | true | none |
| sign against position | grid values x_j from x₀=0 | x_j ∈ (−ε/4, ε/4) by induction; between grid times \|B\| < ε/2; stated ε/2, 3ε/4 are loose but true | true | none |
| product bound, Check 2 | ε=T=1, δ=1/16, 16 steps | P(N≥1)=0.158655; 4P=0.634621; ½(1−4P)=0.18269; power 16 = 1.54·10⁻¹² | true | none |
| "carries this bound to every tube" | h(t)=10t, T=ε=1 | P(sup\|B−h\|<1) ≤ P(B₁>9) = 1.13·10⁻¹⁹ < 1.54·10⁻¹² | explicit bound does not carry; positivity does | C01 |
| transfer of positivity | law(B−h) = D·law(B), D > 0 | W(A) > 0 ⇒ ∫_A D dW > 0 | true | none |
| every neighbourhood contains a tube | K ⊂ ℝ≥0 compact ⇒ K ⊂ [0,T] | basic set {sup over [0,T] of \|η−ω\| < ε′}; polygonal h within ε′/2 of ω; tube of radius ε′/2 around h inside | true | none |
| bridge map onto paths vanishing at 0 and 1 | η with η(0)=η(1)=0 | image of η is η − t·0 = η; image of a full-support law under a continuous surjection has full support | true | C02 (provider) |
| bridge covariance against §1.4 | s, t ∈ [0,1] | min(s,t) − st − st + st = min(s,t) − st, §1.4's formula at T=1 | agrees | none |
| Check 3 | sup over [0,1] of \|ω\| < ε/2 | \|ω(t) − tω(1)\| < ε/2 + ε/2 = ε; X(1) = 0 always ⇒ {X(1)>0} null | true | none |
| degenerate T → 0, ε large | tube {\|ω(0)\| < ε} | measure 1; bound still > 0 | consistent | none |
| Lean `brownian_fullSupport` against README | `#check @` on a copy | ∀ W [IsProbabilityMeasure W], IsBrownianReal (fun t ω => ω t) W → IsOpen U → ω ∈ U → ω 0 = 0 → 0 < W U; σ-algebra `borel` by `rfl` | matches | none |
| one-tactic probe | `IsOpen.measure_pos`, `simp`, `positivity`, `exact?` | first three fail; `exact?` finds only the theorem itself | not padding | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.4 | StochasticCalculus §1.2 | yes | yes: probability law on `C(ℝ≥0, ℝ)` with Brownian coordinates, restriction consistency | own section |
| §8.4 | StochasticCalculus §1.4 | yes | partly: sign symmetry, deterministic time shift, bridge law; not the bridge map | C02 |
| §8.4 | StochasticCalculus §6.1 | yes | yes: deterministic-time independent increments, inside the restart proof | C03; also pinned in Mathlib |
| §8.4 | StochasticCalculus §6.2 | yes | yes: P(∃s≤t, B_s≥a) = 2P(B_t≥a) for a > 0 | realised in Tau Ceti |
| §8.4 | StochasticCalculus §8.2 | yes | yes: positive pushforward density for Cameron–Martin shifts, restriction | own section |
| §8.4 | StochasticCalculus §8.3 | yes | yes: polygonal interpolation, equivalence from strict positivity | own section |

- Downstream use: KPZUniversalityClassDictionary §2.1 (positive acceptance probability of avoiding bridges), 4 clauses: standard bridge law → Tau Ceti `TauCeti.standardBrownianBridgeMeasure`; full support of Wiener measure → §8.4 with W = `TauCeti.wienerMeasure` (hypothesis is `TauCeti.isBrownianReal_eval_wienerMeasure`, same type); bridge map continuous and onto → §8.4 route with `TauCeti.standardBrownianBridgePath`; products of full-support laws → the consumer's own argument.
- Source locators checked against the text: 3 (Lalley, Proposition 4, equation (32), p. 16: `lalley` line 619; Mörters–Peres, Theorem 1.38, p. 25: `morters-peres` line 1491; Remark 1.43, line 1745). §8.4 cites no source and derives from its needs. Of the seeded sample only 8.1 and 8.3 touch the change (as cited sections, unaltered); the other sampled sections lie in untouched text and were not reviewed.
- Library declarations opened at the pins: Mathlib `IsPreBrownianReal`, `IsBrownianReal`, `IsBrownianReal.neg`, `IsBrownianReal.shift`, `IsPreBrownianReal.indepFun_shift` (Probability/BrownianMotion/Basic.lean), `ContinuousMap.measurableSpace` (MeasureTheory/Constructions/BorelSpace/ContinuousMap.lean); Tau Ceti `isBrownianReal_eval_wienerMeasure`, `ae_eval_zero_wienerMeasure` (WienerMeasure.lean), `standardBrownianBridgePath`, `standardBrownianBridgeMeasure` (Bridge/Standard.lean), `IsBrownianReal.measure_exists_le_ge` (Reflection.lean). Neither library has a support or open-set positivity statement for Wiener or bridge measure.
- Cross-roadmap citations: §8.4 cites no other roadmap; the consumer's citations of §8.4 (KPZUniversalityClassDictionary lines 273, 281, 363, 1264, 1346) use what §8.4 states.
- Numbering and placement: 8.4 follows 8.3 before Layer 8's Examples; the README at the merge base mentions no 8.4; 51 insertions, no deletion, no list line added.
- Automatic checks: the worker's all passed. Dependency check rerun: `depcheck: 33 roadmaps, 127 edges, 0 problem(s)` (no UPWARD or CYCLE line). No change outside the two folders of the pull request.
- Elaboration of `Suggested.lean`: exit 0, 41 `sorry` warnings and no other message; no binder lost on the new theorem.
- Overlap check: read GeneralTheoryOfProcesses and SemimartingaleIntegration (open, one pull request), BanachValuedMartingales, LevyProcesses, PointProcesses, FinancialMathematics, PositiveSelfSimilarMarkovProcesses, and by search StandardDistributions and BayesianInverseProblemsAndGaussianPriors; nothing shared with §8.4 (StandardDistributions owns only the support of finite-dimensional Gaussian laws; GeneralTheoryOfProcesses names this roadmap as owner of Wiener measure). Two other open pull requests change this folder; both merge cleanly with this head, and the larger keeps §§8.1–8.3 and adds no §8.4.

Source independence: changed passages only; 5 passages of §8.4 (statement, two route paragraphs, Checks, Lean docstring) compared with 2 sources (Mörters–Peres §1.4 with Theorem 1.38 and Remark 1.43; Lalley §4), none shared; §8.4 cites no source; largest share of the README's locators: the MATH5695 outline notes (waived, not readable), then Karatzas–Shreve (uncertified); arrangement not compared, since the change adds, removes or reorders no layer.

Research link: §8.4 is the support fact with which KPZUniversalityClassDictionary §2.1 makes the Brownian Gibbs property of Corwin–Hammond (2014) well defined; it rests on this roadmap's Cameron–Martin layer (Mörters–Peres, Theorem 1.38; Hairer 2009, Theorem 4.44). The line rests on the two READMEs.

## Not verifiable

- Karatzas–Shreve §2.8, cited in §6.2 on which §8.4 relies: recorded as uncertified and not read; the reflection identity was checked in Lalley, equation (32), and in the pinned Tau Ceti instead.
- Earlier review of this head: no findings; its four small corrections are unrepaired and stand as C01–C04.

## Source issues

- none

## For the human reviewers

- Not tested: the source with the largest share of the README's locators, the MATH5695 outline notes (waived), could not be read; §8.4 was not compared with it, and §8.4 does not cite it.
