# Review of PointProcessLikelihood (pull request #3440 at 3ba58cf)

**Verdict:** needs changes

**Summary.** Changes are needed: three findings. The window theorems of Layers 1–2 carry no hypothesis on the state space and fail where the diagonal is not measurable; the maximum-likelihood theorem of 2.4 constrains the intensities only on the open set Θ while the estimator ranges over its closure, and a concrete family refutes it; and Kakutani's dichotomy is stated both here and in the open BayesianInverseProblemsAndGaussianPriors roadmap. There are four small corrections and one format note, none blocking. None of the six cited books could be read legally, so no locator was checked against its text, and the reuse of eight declarations from the PointProcesses proposal is left to the human reviewers.

## R01 (P2) — The window theorems of Layers 1–2 are stated for an arbitrary measurable space S, and fail when the diagonal of S is not measurable

An implementer cannot prove 1.1, 1.3, 1.4, 1.5, 2.2 or 2.4 as stated, and the supplier theorems their routes cite do not apply. The Conventions give S no hypothesis (lines 110–117), and both Lean sections open with `variable {S : Type*} [MeasurableSpace S]` (`Suggested.lean`, lines 183 and 288). FiniteGibbsPointProcesses states 1.2–1.3 under its standing assumption that S is locally compact Polish with its Borel σ-algebra.

Take S uncountable with the countable–cocountable σ-algebra, μ the measure that is 0 on countable sets and 1 on cocountable ones, W = S, ρ₀ = 1, ρ₁ = 2. Then μ is a probability measure with μ{x} = 0 for every x, so every hypothesis of the theorem of 1.1 holds. A measurable function on Sⁿ is constant on Cⁿ for some cocountable C, so a measurable function below `e⁻¹ 2^{card}` composed with `toConfig` is at most `2e⁻¹` almost everywhere for n ≥ 1. The left side of 1.1 has total mass 1; the right side has total mass `e⁻²(1 + 2(e − 1)) = 0.600424`. The same space refutes 1.3 and 1.4 (the law on configurations only sees whether the configuration is empty), and in 1.5, 2.2 and 2.4 the sum over the points of a configuration is not measurable. The sentence "so that a configuration loses no multiplicity" (line 117) needs the diagonal to be measurable as well as the atoms to be null.

Smallest change: adopt the supplier's standing assumption on S in the Conventions and in the `variable` lines of the two Lean sections (a standard Borel S, or any S with measurable diagonal, would also do). The criterion of 1.2 and the pointwise identity of 2.1 hold without it. The example above would serve as a negative-control Check.

## R02 (P2) — The maximum-likelihood theorem of 2.4 maximizes over the closure of Θ, but B1–B5 constrain the intensities only on Θ, and a family satisfying them has an inconsistent estimator

`IsPoissonMLE` takes the maximum over `closure Θ` (README lines 476–477; `Suggested.lean`, lines 398–401), while every regularity field of `KutoyantsMLEConditions` is quantified over θ ∈ Θ (`contDiffOn … Θ`, `∀ θ ∈ Θ`, `⨆ θ ∈ Θ`, lines 415–444); at a boundary point only positivity, measurability and finite mass are asked. So the intensity at a boundary point is free.

Take p = 1, μ Lebesgue, Wₙ = [0, n + 1], Θ = (1, π) ∪ (π, 5), and ρₙ(θ, x) = max(θ, ½) for θ ≠ π: this is the family of the README's own Checks (lines 512–518), and the same computations give B1–B5 (the bounds are `b/n`, `√(θ₁/θ₂)`, `n^{−1/4}` terms, `a^{3/4}/√b` and `θ²/θ₁²`). Put ρₙ(π, x) = 2(1 ± εₙ), with + on the first half of Wₙ, − on the second, and `εₙ = (2(n + 1))^{−1/2}`. B1 still holds, and nothing else mentions θ = π. A maximizer over [1, 5] exists at every configuration, since N/(n + 1) ≠ π. At the true value ϑ = 2, the log-likelihood at π exceeds the supremum over the rest by a quantity that converges in law to `Z₁ − ½ − ½Z₀²` for independent standard normals, which is positive with probability 0.2007 (simulation of the exact model: 0.2001 at n = 50 and 0.2002 at n = 400). On that event every maximum-likelihood estimator equals π, so Tₙ does not tend to 2 in probability and `poissonMLE_asymptotics` fails.

Smallest change: add to B2 that θ ↦ `poissonLogLikelihood` of ρₙ is continuous on the closure of Θ at every configuration (or whatever Kutoyants assumes of the family on the closure, which I could not read), in README and Lean alike; then the supremum over the closure is the supremum over Θ.

## R03 (P2) — Kakutani's dichotomy has two owners: 1.6 here and 1.2 of the open BayesianInverseProblemsAndGaussianPriors roadmap

Two roadmaps would each build the same theorem. Here it is `infinitePi_absolutelyContinuous_iff` (README line 294): for Qᵢ ≪ Pᵢ, absolute continuity iff the partial products of the affinities are bounded below, and singularity otherwise. Pull request #3261 states `infinitePi_kakutani` (its README, line 212; its `Suggested.lean`, line 205): equivalent factors with a summable series of squared Hellinger distances give equivalent products, a divergent series gives singular ones. Both use `Measure.infinitePi` and the affinity of MathematicalStatisticsNonparametric §1.1, and the statement here implies the other (summability of `2(1 − aₙ)` with positive aₙ is a positive lower bound for the partial products). Neither README names the other, while Downstream consumers here (lines 920–922) says that the Gaussian case will consume 1.6.

Smallest change: name one owner. Either this roadmap keeps 1.6 and its Scope and ownership says that the two-sided form of the other roadmap is the special case it supplies, with that roadmap citing 1.6; or 1.6 cites the other roadmap's 1.2 and keeps only the one-sided strengthening, saying in one clause how it differs. The pull request description should then name the dependency.

## C01 — The README, in three places, and `Suggested.lean`, in nine, point at "Layer 10 of the open PointProcesses proposal", a text that is not a roadmap on main

A reader cannot resolve the pointer: the proposal is an unmerged pull request, its layer numbers can change, and "open" describes the day of writing (README lines 571, 985 and 1102; `Suggested.lean`, lines 39, 487, 502, 518, 526, 539, 549, 559 and 570). I compared the eight declarations with that proposal's `Suggested.lean` at head 234a33d (lines 889–989): the bodies and statements agree, and the binder differences are as described.

The statements would read timelessly if Scope and ownership said what this roadmap owns in Layer 3 without reference to the unmerged text, and the credit, with the head it was read at, stayed in the pull request description, where it already is in full. The credit itself should not be lost.

## C02 — Campbell's formula is cited to FiniteGibbsPointProcesses 1.3, which defines it but does not prove it for the Poisson law

The route of 1.4 (line 247) and the supplier contract (lines 1024–1025) use "Campbell's formula (FiniteGibbsPointProcesses 1.3)". In that roadmap 1.3 has the predicate `HasIntensity`, whose content is Campbell's formula, and no statement that the Poisson law with density `poissonConfigDensity μ W ρ` satisfies it. What 1.4 needs follows from that roadmap's Georgii–Nguyen–Zessin formula with the Poisson density and a function g that ignores the configuration, or directly from the Poisson sums of its 1.2. Cite one of those.

## C03 — The uniqueness of compensators is stated for an arbitrary filtration, while the cited StochasticCalculus 2.5 works on a usual basis

`IsCompensator.ae_eq` has any filtration, and Layer 4 applies it to the raw internal history. StochasticCalculus 2.5 states its dual predictable projection and Doob–Meyer uniqueness with `[P.IsComplete] [Filtration.IsRightContinuous 𝓕]` and null sets visible at time 0, so an implementer who follows the *Needs:* line of 3.2 cannot apply it. The route would be complete with one sentence on the passage: the predictable σ-algebras of 𝓕 and of its right-continuous completion agree on (0, ∞) × Ω up to evanescent sets, and neither N nor A charges time 0.

## C04 — Two declarations of `Suggested.lean` are not headline theorems

`tendsto_poissonFisherInformation_linearTrend` (line 473) is the limit of one explicit integral, `∫_0^n x²/(ϑx + a) dx / n² → 1/(2ϑ)`, and `poissonConfigDensity_eq_exp_poissonLogLikelihood` (line 319) holds pointwise by unfolding two definitions and splitting `∫_W (ρ − 1) dμ`. Neither closes by one tactic, but neither asks an implementer for any of the theory. They would be better marked as sanity checks on `poissonFisherInformation` and `poissonLogLikelihood`, or kept in the README only, where 2.5 and 2.1 already state them with their Checks.

## N01 — TeX-style exponents outside code spans

Lines 377 and 380 (`e^{ϑx}`) and line 515 (`n^{1/4}`) have braces outside a code span; put them in code spans as elsewhere.

## Questions for the author

- Does Kutoyants state B1–B5, or the continuity of the family, on the closure of Θ (see R02)? The book is behind a paywall and I could not read pp. 49–51.
- In (2.18) of B4, does the factor multiplying the Hellinger distance carry a positive power of ‖φₙ‖, as in `Suggested.lean` line 437? With the constant family it holds exactly at the exponent ½, which made me want to compare with the printed condition; I could not.
- Does Brémaud's Theorem A.5.4 assume only Qᵢ ≪ Pᵢ, as 1.6 does, or mutual absolute continuity? The one-sided form is true (it is the form in Williams' book), but I could not check which the cited theorem states.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 likelihood ratio | Lebesgue [0,1], ρ=1,2; Dirac atom; cocountable S | mean 1; `e⁻²·8/6`=0.180447; atom 1.367879 vs 0.735759; cocountable: masses 1 vs 0.600424 | false without hypothesis on S | R01 |
| 1.2 absolute continuity | ν₀=0; ν₁=0; general S | δ_∅ charged `e⁻¹`; event "a point in A": 0 vs `e^{−ν₁W}ν₁(A)`>0 | holds, both directions, any S | none |
| 1.3 Hellinger affinity | μ(W)=1, ρ=1,4; Dirac; ρ=1/u; ∫ρ₁=∞ | `e^{−1/2}`=0.606531; atom 0.364175; 0 vs 1; both sides 0 | holds on Polish S | R01 |
| 1.4 Kullback–Leibler | ρ=1,2; ρ₁=0; ρ₀=1/u; `klDiv` opened | 0.386294; 1; ∞=∞; bound `ρ₀/2 − 3ρ₁/2` from log t ≤ √t | holds on Polish S | R01, C02 |
| 1.5 Poisson CLT | fₙ=`n^{−1/2}` on [0,n]; atom nδ_a; g(u)=u on [0,2] | variance 1; atom: `n^{−1/2}−√n`; mean 0, variance 8/3 | holds on Polish S | R01 |
| 1.6 Kakutani | Bernoulli(½) vs ½+1/i; vs 0.6; P=Q; one singular factor | 0.805504; 3.954·10⁻⁵; 1; affinity 0 forces singular | holds; hQP needed | R03 |
| 1.7 Poisson dichotomy | h=1+e^{−x}; h=4; h=0; one atom | 0.096051; ∞; ν(X); 0.606531 vs 0.869830 | holds, atoms allowed | none |
| 2.1 log-density | two points 1.5, 0.7; W=ℝ; psiDot ρ=ϑ | 0.386273 both; `e⁻²∏ρ` vs `∏ρ`; 1/3; information 2/3 | holds pointwise | C04 |
| 2.2 LAN | constant ϑ=2 on [0,n], u=1 | (2.6): 0.001141, 0.000121; (2.7): −0.022387, −0.007331; `∫⟪v,φq⟫²=‖v‖²` | consistent with 1.5 and MSA 7.3 | R01 |
| 2.3 Hájek–Le Cam | N/n, squared loss; constant estimator | risk (n/ϑ)(ϑ/n)=1; constant: 0 at h=0, ‖h‖² at h | matches MSA 7.5–7.6 as stated there | none |
| 2.4 MLE | constant family, Θ=(1,π)∪(π,5), adversarial ρ at π | P(Tₙ=π)→0.2007; simulated 0.2001, 0.2002; fourth moment 3+1/(nϑ) | false as stated | R02 |
| 2.5 linear trend | ϑ=2, a=1, n=10…10⁴ | 0.228806, 0.247566, 0.249751, 0.249975; closed form 2475.662913 = quadrature | holds | C04 |
| 3.1 carrier, history | δ at time 0; double event; `pastRestrict 0` | excluded; not time-simple; zero measure, so 𝓕₀ trivial | definitions determine the object | C01 |
| 3.2 uniqueness | deterministic event; mass at time 0; raw filtration | atom δ_s⊗κ; E A({0}×E)=E N({0}×E)=0; Gₙ carries mass ≤ n | holds; route needs a bridge | C03 |
| 3.3–3.4 | H=1; H=1{t=T₁}; Gamma(2,2) hazard | Nₜ−t mean 0; 0.632121 ≠ 0; 4u/(1+2u)=4/3 at 1 | hold | none |
| 4.1–4.2 likelihood | λ≡c; without +1; pure birth k²; K≡4 | mean 1; `e^{−1.3}`=0.272532; 0.963945, 0.699374, 0.270000; `e⁴`, `e⁹` | hold; supermartingale strict | none |
| 4.3 Girsanov | λ≡2, T=1.3 | P(N=3)=0.217572 both ways; after T intensity 1 | holds | none |
| 4.4 Jacod, uniqueness | hazard 1/(1−t) with survival zero; 2N; 2N(t/2) | L(T)=0 where ∫λ=∞, forced by predictability; intensity 2 and 1, not Poisson | hold; time-simplicity needed | none |
| 4.5 bounded intensity | λ≡2; c=0 | E L=1; `Real.log 0`=0 gives factor 1 | follows from 4.2–4.4 | none |
| 5.1 Hawkes compensator | ν=1, h=e^{−s}, events 0.5, 1.2, T=2 | 3.327541 quadrature and closed form; λ(1.2)=1.496585; H(0)=0 at s=T | holds for every path | none |

- Source locators checked against the text: 0 of 53 (no cited text is legally readable).
- Library declarations opened at the pin: 4 (`klDiv`, InformationTheory/KullbackLeibler/Basic.lean:56; `TendstoInDistribution`, MeasureTheory/Function/ConvergenceInDistribution.lean:64; `Filtration.predictable`, Probability/Process/Predictable.lean:52; `NullSingletonClass`, MeasureTheory/Measure/Typeclasses/NullSingletonClass.lean:31).
- Local copies compared with their suppliers' `Suggested.lean`: 13 of 13 identical (SpatialPointProcessFoundations lines 64, 70, 83, 173, 178; StochasticCalculus line 84; FiniteGibbsPointProcesses lines 139, 144, 148, 163; MathematicalStatisticsAsymptotic lines 99, 1118; MathematicalStatisticsNonparametric line 128).
- Cross-roadmap citations resolved: 25 section citations in six roadmaps (five on main, one open), all present; one cited for a statement it does not make (C02).
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 23 `sorry` warnings and nothing else; no `set_option`, no sorry'd data, single Mathlib import.
- One-tactic probe (`rfl`, `simp`, `infer_instance`) on a copy: 0 of 23 close. `#check @name` for all 57 declarations: binders agree with the README, no section variable lost.
- Numerical Checks recomputed: 29 by machine and the remaining closed-form ones by hand; all agree with the README to the printed digits.

Overlap check: read PointProcesses, FiniteGibbsPointProcesses, InfiniteVolumeGibbsPointProcesses, SpatialCoxAndClusterProcesses, DeterminantalPointProcesses, SpatialPointProcessFoundations, MathematicalStatisticsSemiparametric, StochasticCalculus; the temporal carrier, compensators, intensities, hazard compensator, Poisson embedding and Watanabe's characterization are shared with PointProcesses, which is not a citable supplier, so the owner is this roadmap (decision flagged to the human reviewers); Kakutani's dichotomy is shared with BayesianInverseProblemsAndGaussianPriors and has no single owner (R03); nothing shared with the others.

Source independence: 0 passages compared with 0 sources, since none of the six cited texts could be read; largest share Kutoyants, 18 of 53 page locators (Brémaud 17); contents not compared with Kutoyants, whose contents page could not be opened.

Research link: Layer 2 is the likelihood asymptotics of Kutoyants (1998) for Poisson experiments, built on Ibragimov and Has'minskii (1981); Layer 4 is Jacod's likelihood formula and the point-process Girsanov theorem as in Daley and Vere-Jones (2008) and Brémaud (2020), the basis of Hawkes likelihood inference (Ogata's theorem, named under Beyond this roadmap). Rests on the README.

## Not verifiable

- Kutoyants (1998), Brémaud (2020), Daley and Vere-Jones I (2003) and II (2008), Reiss (1993): the sources service resolves each only to a paywalled publisher page; no locator of the seeded sample (1.1, 1.2, 1.4, 1.6, 1.7, 2.1–2.5, 3.1, 3.2, 4.2, 4.4, 4.5) was read at its text.
- Karr (1991): no legal copy found by the sources service.
- The hypotheses of Kutoyants' A1–A3 and B1–B5 as transcribed in the two structures: checked for internal consistency only (table rows 2.2 and 2.4).
- The simulated remainder figures of the first Check of 2.2 (seed 1): not rerun.

Automatic checks set aside as false positives: the lead that `TemporalPointMeasure.IsTimeSimple` is declared nowhere (it is declared in `Suggested.lean`, line 503).

## Source issues

- none

## For the human reviewers

- **Licence and ownership.** Eight declarations of Layer 3 are copied, as the description says, from `TauCetiRoadmap/PointProcesses/Suggested.lean` of pull request #417 (another contributor, unmerged, head 234a33d, lines 889–989). Which roadmap owns them is yours to decide.
- **Not tested.** Wording and arrangement were not compared with any source: all six books are paywalled or unavailable. Kutoyants has the largest share of locators (18 of 53).
- **Supplier still open.** Layers 1–2 rest on FiniteGibbsPointProcesses 1.1–1.3 and 6.1, pull request #3229, not yet on main; the description lists it as a dependency.
