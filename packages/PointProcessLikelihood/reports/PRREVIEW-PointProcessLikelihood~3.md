# Review of PointProcessLikelihood (pull request #3440 at 634be21)

**Verdict:** needs changes

**Summary.** Changes are needed: one finding. The maximum-likelihood theorem of 2.4 is stated for an arbitrary open bounded parameter set Θ, and a family on a Θ with infinitely many components satisfies B1–B5 and the continuity on the closure while every maximum-likelihood estimator is inconsistent; convexity of Θ removes the example. The three findings of the previous review are repaired. There are one small correction and one format note, neither blocking. No cited book could be read legally, so no locator was checked against its text, and the reuse of eight declarations from the PointProcesses proposal is left to the human reviewers.

## R01 (P1) — The maximum-likelihood theorem of 2.4 is false for a parameter set with infinitely many components: B1–B5 and the continuity on the closure hold, and every maximum-likelihood estimator leaves the true component

An implementer cannot prove `poissonMLE_asymptotics`: `KutoyantsMLEConditions` asks of Θ only `IsOpen` and `IsBounded` (`Suggested.lean`, lines 384–385; README 2.4, line 478, "on an open bounded Θ"), and B3–B4 control the family only from a compact K ⊆ Θ, which meets finitely many components.

Take p = 1, μₙ Lebesgue, Wₙ = [0, n + 1], and Θ = (1, 2) ∪ ⋃_{j ≥ 1} (aⱼ, aⱼ + 4⁻ʲ) with aⱼ = 3 + 2⁻ʲ; its closure adds the endpoints and the point 3. Put ρₙ(θ, x) = θ on [1, 2]; ρₙ(θ, x) = 5(1 + θ − aⱼ)(1 + h_{n,j} 1_{A_{n,j}}(x)) on the closure of the j-th small interval; and ρₙ = 5 elsewhere. Here Hₙ = e^{10(n+1)} − 1, wₙ = √(n + 1)/Hₙ, the sets A_{n,j} = [(j − 1)wₙ, jwₙ) for j ≤ Jₙ = ⌈(n + 1)/wₙ⌉ cover Wₙ, h_{n,j} = Hₙ for j ≤ Jₙ and h_{n,j} = 0 for j > Jₙ. On every component the score Ψ̇ₙ(θ, θ, x) is 1/θ or 1/(1 + θ − aⱼ), free of x, and the information is n′/θ or 5(n′ + h_{n,j}wₙ)/(1 + θ − aⱼ), with n′ = n + 1 and h_{n,j}wₙ ≤ √n′. So: B1 holds; (2.14) is at most 2/n′; the ratio in (2.15) is at most √20; (2.19) with m = 1 is at most 4; for a compact K, which meets finitely many components, all with j ≤ Jₙ eventually, (2.16) and (2.17) are `O(n^{−1/4})` and `O(n^{−1/2})` with `λₙ = n^{1/4}`, exactly as in the README's Check for the constant family; and (2.18) with exponent ½ is bounded below, since two different components differ either by the intensities 5 against at most 2 on Wₙ or by a spike of Hellinger mass `5 Hₙ wₙ ≈ 5√n′`, and `(1/n′)^{1/4} · (√n′)^{1/2}` is constant. The log-likelihood is continuous on the closure of Θ at every configuration: the components have disjoint closures, and near 3 only components with j > Jₙ occur, where ρₙ = 5(1 + θ − aⱼ) → 5. A maximizer exists (compact closure) and can be chosen as a function of the number of points and the counts in the A_{n,j}, hence measurable.

At ϑ = 3/2, with probability tending to 1 the configuration has between 1 and 3n′ points; a point lies in some A_{n,j}, and the log-likelihood at aⱼ is at least `10n′ − 5(n′ + √n′) + n′ = 6n′ − 5√n′`, while its supremum over [1, 2] is at most `N log 2 ≤ 2.08 n′` (at n = 5: 23.75 against 12.48; at n = 50: 270.29 against 106.05). So every maximum-likelihood estimator is at least 3, and Tₙ does not tend to 3/2 in probability. The bounds of Ibragimov and Has'minskii that the route uses need the increments of the likelihood ratio between any two parameters, which B5 gives only by integrating Ψ̇ along the segment joining them.

Smallest change: add convexity of Θ to B1–B5, in README 2.4 (and in the Summary's sentence on the estimator) and as a field `Convex ℝ Θ` of `KutoyantsMLEConditions`. The Check of 2.4 with Θ = (1, π) ∪ (π, 5), lines 542–548, then needs a convex Θ; Θ = (1, π) with the same perturbed intensity at the boundary point π gives the same limit 0.200662. The example above would serve as the negative control for convexity.

## C01 — Two prose headlines are stated only by pointing at their source: the periodic intensities of 2.5 and the filtered likelihood of 4.5

A reader without the books cannot write either statement down. In 2.5 (lines 558–561) the intensities are "Kutoyants' models A and B", with no formula, parameter set or period. In 4.5 (lines 878–880) the larger history, the integrability of the intensity and the meaning of "its conditional expectation given the observed past" (the predictable version of `E[λ(t, z) | 𝓕_{t−}]`) are not given; and the statement is a change of history, which Scope boundaries (lines 992–994) places outside the roadmap.

It would be enough to write the two intensity families of 2.5 with their parameter sets, and in 4.5 to state the history, the hypothesis on λ and the projection, with a clause in Scope boundaries saying that the projection onto the internal history is the one change of history that is owned.

## N01 — The module docstring does not say which prose headlines are not stated in Lean, or why

`Suggested.lean` says only that the other headlines are "stated in prose" (lines 8–12). One sentence would tell a reader which are corollaries of a stated theorem and a supplier's (the Hájek–Le Cam bound and the convolution theorem of 2.3) and which lack a carrier (the hazard compensator of 3.4 needs regular conditional laws of the successive intervals and marks).

## Questions for the author

- Does Kutoyants take Θ convex in Section 2.1, or pass from B5 to the increment bound (A.1) in another way? The book is behind a paywall and I could not read pp. 49–51.
- Are Kutoyants' models A and B of Example 2.1 both amplitude modulations? I recalled amplitude and phase, and could not open p. 79 to check that "the amplitude" is the parameter in both.

## Earlier findings

- R01 (state space of the window theorems): repaired. The Conventions (lines 111–118) adopt the locally compact Polish space, and the six window theorems carry `[MetricSpace S] [PolishSpace S] [LocallyCompactSpace S] [BorelSpace S]`.
- R02 (maximization over the closure): repaired. B2 has "continuity of θ ↦ `poissonLogLikelihood` on the closure of Θ at every configuration" (line 481; field `continuousOn_logLikelihood`); the earlier example is a Check. R01 above is a different defect.
- R03 (two owners of Kakutani's dichotomy): repaired. 1.6 is a pointer to BayesianInverseProblemsAndGaussianPriors 1.2, whose `infinitePi_kakutani` at its head has the one-sided form cited.
- C01 (pointers to the PointProcesses proposal): partly. One sentence of credit remains in Prior formalization and one comment in `Suggested.lean`; it is a credit, and is left to the human reviewers.
- C02 (Campbell's formula), C03 (usual basis in 3.2), C04 (two sanity checks), N01 (exponents): repaired.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 likelihood ratio | Lebesgue [0,1], ρ=1,2; Dirac atom; cocountable S; route through FiniteGibbs 1.3 with base ρ₀μ | `e⁻¹·8·e⁻¹/6`=0.180447; atom 1.367879 vs 0.735759; mass 0.600424; density `e^{∫(ρ₀−ρ₁)}∏ρ₁/ρ₀` | holds | none |
| 1.2 absolute continuity | ν₀=0; ν₁=0; W=∅; any S | δ_∅ has mass `e⁻¹`; event "a point in A": 0 vs `1−e^{−ν₁A}`; both laws δ_∅ | holds both ways | none |
| 1.3 Hellinger affinity | ρ=1,4; atom; ρ=1/u; μ(W)=0 | 0.606531; atom 0.364175; 0 vs 1; both sides 1 | holds | none |
| 1.4 Kullback–Leibler | ρ=1,2; ρ₁=0; ∫ρ₀=∞; `klDiv` not ≪ branch | 0.386294; 1; ∞=∞; integrand ≥ `ρ₀/2−3ρ₁/2` | holds | none |
| 1.5 Poisson CLT | fₙ=`n^{−1/2}`; atom nδ_a; p=0 | variance 1; `n^{−1/2}−√n`→−∞; trivial | holds | none |
| 1.6 Kakutani (pointer) | supplier statement at its head | νₙ≪μₙ and summable ⇒ ≪; not summable ⇒ ⟂, no hypothesis | matches citation | none |
| 1.7 Poisson dichotomy | h=1+e^{−x}; h=4; h=0; atom; ν=0 | 0.096051; ∞; ν(X); 0.606531 vs 0.869830; L=L′=δ₀ | holds, atoms allowed | none |
| 2.1 definitions | ρ≡ϑ=3; two points; W=ℝ; linear trend | score 1/3; information 2/3; 0.386273; 2475.662913, 0.228806 | hold | none |
| 2.2 LAN | constant ϑ=2, u=1; derivation from (2.6), (2.7), 1.5 | (2.6): 0.001141, 0.000121; (2.7): −0.022387, −0.007331; `∫⟪v,φq⟫²=‖v‖²` | consistent with supplier 7.3 | none |
| 2.3 Hájek–Le Cam | N/n squared loss; constant estimator | risk 1 = `∫z²dN(0,1)`; 0 at h=0, ‖h‖² at h | matches supplier 7.5–7.6 | none |
| 2.4 MLE | constant family; components accumulating at 3 with spikes | 3.05, 3.0005; 0.200662; `6n′−5√n′` vs `2.08n′`: 23.75 vs 12.48 | false as stated | R01 |
| 2.5 windows | n=5 copies; periodic example | 10/3; no intensity given | information identity holds | C01 |
| 3.1 carrier, history | δ at time 0; double event; ∑δ_{1/k}; `pastRestrict 0` | excluded; mass 2 at t=1; infinite on [0,1]; zero measure, 𝓕₀ trivial | definitions determine object | none |
| 3.2 uniqueness | mass at time 0; deterministic event; one Exp(γ) event | `E A({0}×E)=E N({0}×E)=0`; atom δ_s⊗κ; γ(t∧X) | holds | none |
| 3.3 martingale | H=1; H=1{t=T₁} | mean 0; 0.632121 ≠ 0 | holds | none |
| 3.4 hazard, Poisson intensity | Exp(γ); Gamma(2,2); Q uniform | hazard γ; 4/3 at u=1; `E N((1,3]×[0,½])`=1 | hold | none |
| 4.1 likelihood | λ≡c; without +1; T=0 | mean 1; `e^{−1.3}`=0.272532; L(0)=1 | holds | none |
| 4.2 supermartingale, mean one | rates k²; K≡4 | 0.963945, 0.699374, 0.270000; `e⁴`=54.598150, `e⁹`=8103.083928 | hold; strict in general | none |
| 4.3 Girsanov | λ≡2, T=1.3 | P(N=3)=0.217572 both ways | holds | none |
| 4.4 Jacod, uniqueness, Watanabe | hazard 1/(1−t); 1/t; 2N(t/2) | `L=e^{T₁}`, law uniform; no law exists; intensity 1, jumps 2 | hold | none |
| 4.5 bounded intensity, filtered | λ≡2; c=0 | E L=1; `Real.log 0`=0 gives factor 1; filtered form unstated | first headline holds | C01 |
| 5.1 Hawkes compensator | ν=1, h=e^{−s}, events 0.5, 1.2; s=T; s=0 | 3.327541 both; 1.496585; H(0)=0; no mass | holds for every path | none |

- Source locators checked against the text: 0 of 69 page locators (no cited book is legally readable).
- Library declarations opened at the pin: `Filtration.predictable` (Mathlib/Probability/Process/Predictable.lean:52); the 15 Mathlib names of the supplier contracts elaborate; no Kakutani dichotomy, compensator or Poisson random measure in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 24 section citations in eight roadmaps (six on main, two open), all present and cited for what they state; four local copies of FiniteGibbsPointProcesses compared with its head, identical.
- Dependency check: `depcheck: 35 roadmaps, 261 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration of `Suggested.lean`: 22 `sorry` warnings and nothing else; no `set_option`, no sorry'd data; one Mathlib import.
- One-tactic probe (`rfl`, `simp`, `infer_instance`) on a copy: 0 of 22 close; the σ-algebra found on `Finset S` in the namespace is `configMeasurableSpace` (by `rfl`).
- Numerical Checks recomputed: 20 by machine, the closed forms by hand; all agree with the README to the printed digits.

Overlap check: read PointProcesses, FiniteGibbsPointProcesses, InfiniteVolumeGibbsPointProcesses, SpatialCoxAndClusterProcesses, DeterminantalPointProcesses, SpatialPointProcessFoundations, MathematicalStatisticsSemiparametric, StochasticCalculus; the temporal carrier, compensators, intensities, hazard compensator, Poisson embedding, Watanabe's characterization and the Hawkes intensity are shared with PointProcesses, which is not a citable supplier and places likelihoods and the Girsanov theorem outside its scope, so the owner is this roadmap (decision flagged to the human reviewers); Kakutani's dichotomy is owned by BayesianInverseProblemsAndGaussianPriors; the unmarked counting-process compensator is owned by StochasticCalculus 2.5 and cited; nothing shared with the others.

Source independence: 0 passages compared with 0 sources, since none of the six cited books could be read; largest share Kutoyants, 23 of 69 page locators (DVJ II 19, Brémaud 16); contents not compared with Kutoyants, whose contents page could not be opened.

Research link: Layer 2 is the likelihood asymptotics of Kutoyants (1998) for Poisson experiments, built on Ibragimov and Has'minskii (1981); Layer 4 is Jacod's likelihood formula and the point-process Girsanov theorem as in Daley and Vere-Jones (2008) and Brémaud (2020), the basis of Hawkes likelihood inference (Ogata's theorem, named under Beyond this roadmap). Rests on the README.

## Not verifiable

- Kutoyants (1998), Brémaud (2020), Daley and Vere-Jones I (2003) and II (2008), Reiss (1993): each resolves only to a paywalled publisher page; no locator of the seeded sample (1.1, 1.2, 1.7, 2.1–2.3, 2.5, 3.1, 3.2, 3.4, 4.1, 4.2, 4.4, 4.5) was read at its text.
- Karr (1991): no legal copy found.
- Ibragimov and Has'minskii (1981): the book's DOI resolved to an unrelated open deposit (a paper on random forests carrying that DOI); not used.
- Kutoyants' A1–A3 and B1–B5 as transcribed in the two structures: checked for internal consistency and against the README's Checks only.
- The simulated remainder figures of the first Check of 2.2 (seed 1): not rerun.

Automatic checks set aside as false positives: the two mentions of the PointProcesses proposal (README, Prior formalization; one comment in `Suggested.lean`) are a credit for copied declarations, not a citation of it as a supplier; the lead that `TemporalPointMeasure.IsTimeSimple` is declared nowhere (it is declared in `Suggested.lean`, line 486).

## Source issues

- none

## For the human reviewers

- **Licence and ownership.** Eight declarations of Layer 3 are copied, as the README and the description say, from the `Suggested.lean` of pull request #417 (PointProcesses, another contributor, unmerged). Which roadmap owns them is yours to decide.
- **Not tested.** Wording and arrangement were not compared with any source: all six books are paywalled or unavailable. Kutoyants has the largest share of locators (23 of 69).
- **Suppliers still open.** Layers 1–2 rest on FiniteGibbsPointProcesses 1.1–1.3 and 6.1 (#3229), and 1.7 on BayesianInverseProblemsAndGaussianPriors 1.2 (#3261); the description lists both as dependencies.
