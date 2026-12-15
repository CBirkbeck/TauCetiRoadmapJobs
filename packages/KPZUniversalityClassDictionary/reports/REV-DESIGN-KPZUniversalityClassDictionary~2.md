<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34902#issuecomment-7727779246 -->
Review (claude) of 71ab6ae

Verdict: needs_changes

**Source independence:** 27 passages compared with 13 sources, none shared beyond what a definition forces (longest common run 14 words, the opening of DDV Definition 3.1 at DDV2024 line 718); largest share QRV2022, 14 of 89 locators in the layers; contents compared with QRV2022 (its sections 2–3 against 5.1, 5.3 and 7.2, which Layers 5–7 interleave with the Walsh integral, the heat kernels and 7.1): independent.

**Research link:** The sections are the vocabulary in which Dauvergne 2025 (geodesic networks), Das–Dauvergne–Virág 2026 (large deviations), Aggarwal–Huang 2025 and 2026 (Airy line ensemble), Quastel–Ramírez–Virág 2025 and Barraquand–Corwin–Yang 2024 state their main theorems; rests on the README's Downstream consumers and the sources read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) CS18 Proposition 2.7 gives uniqueness only among solutions with a second-moment bound, and 7.1 and 8.1 cite it for all mild solutions

   A reader of 8.1 takes "for every Hopf–Cole solution" to be the same as "for the solution", because the next sentence says the solution is unique; an implementer who later states BCY Theorem 1.8 with this notion of stationarity would be stating more than BCY prove.

   In 7.1 a mild solution is a predictable field with `∫₀^r ∫_D p²Z² < ∞` almost surely and the integral equation; no moment condition is asked. The closing sentence of the four-parameter paragraph of 7.1 cites "existence and uniqueness of mild solutions (Walsh; CS18 Proposition 2.7 for A, B ≥ 0 …)", and the stationarity bullet of 8.1 says "that a solution exists and is unique is CS18 Proposition 2.7 for A, B ≥ 0, that is u, v ≥ ½, and for all real u, v is quoted in BCY §4.1 after (101)". CS18 Proposition 2.7 says the mild solution is unique in the class of adapted processes whose second moment, weighted by e^(−aX), is bounded uniformly in time and space (its display (2.11); CS2018 lines 518–524), and BCY quote the result as uniqueness "subject to a finite second moment condition" (BCY2023 lines 3057–3058). Neither source proves uniqueness in the wider class of 7.1. So the stationarity of 8.1, which asks the conclusion "for every Hopf–Cole solution h", ranges over solutions about which CS18 and BCY say nothing, and BCY Theorem 1.8, which speaks of the solution of their Definition 4.1, is not a statement about that notion.

   Smallest change, in three places. In 7.1 and in 8.1 write "unique among solutions with `sup over r ≤ T and x of E Z(r, x)² < ∞` (CS18 (2.11))". In the stationarity bullet quantify over the Hopf–Cole solutions whose Z has that bound. Tested on the case the sentence is about: for u, v ≥ ½ the class then holds exactly one solution for a given noise and datum, "for every" and "for the" agree, and the notion is the one BCY Theorem 1.8 uses. The sentence of 8.2 that calls the common law of narrow-wedge solutions "a uniqueness theorem" would take the same qualifier.

**Summary.** All eleven remarks of the first review are repaired, and the repaired passages, the fifteen sampled targets, the suppliers and the pinned declarations check out. One finding blocks: 7.1 and 8.1 say that mild solutions on [0, 1] are unique by CS18 Proposition 2.7, but that proposition proves uniqueness only among solutions with a second-moment bound, a condition the roadmap's notion of mild solution does not carry, and the stationarity notion of 8.1 quantifies over all of them. There are four small corrections and one format note, none blocking.

## Repairs of the previous review

| previous remark | state | repaired passage |
|---|---|---|
| F01, path form of the last passage value | repaired | 3.2: "the supremum over all nonincreasing càdlàg π … with jump times t_(i−1) = inf{r ∈ [x, y] : π(r) < i}, and t_(i−1) = y when no such r exists (Dau23 (13)); no endpoint values are prescribed", with the *Endpoint convention* Check |
| F02, CS18 Proposition 2.7 needs A, B ≥ 0 | repaired for that hypothesis; a second hypothesis of the same proposition is R01 below | 7.1: "CS18 Proposition 2.7 for A, B ≥ 0, that is μ ≥ 0 ≥ ν; for all real Robin data, the results quoted in BCY §4.1 after (101)"; 8.1 likewise with "u, v ≥ ½" |
| C01, nonempty families | repaired | 3.1: "pointwise suprema of nonempty families … The empty family is excluded" |
| C02, two-sided Brownian motion | repaired | 3.2: "f_i(t) = B_i(t) for t ≥ 0 and f_i(t) = B′_i(−t) for t < 0, with all B_i, B′_i independent" |
| C03, QRV Definition 10 | repaired | 5.3: "*Functions* (QRV Definition 10, its last sentence)" |
| C04, BCY Theorem 1.8 | repaired | 8.3: "proved there for all real u, v modulo their Conjecture 4.2, and unconditional for u + v ≥ 0 and L = 1" |
| C05, AKQ point-to-line statements | repaired | 9.1: "AKQ Definition 4.1, stated there from the origin", "the point-to-point analogue of AKQ Lemma 4.2" |
| C06, route of full support | repaired | contract of StochasticCalculus §8.4: restart of §6.1 at the times jδ, reflection of §6.2 on each block |
| C07, predictable version | repaired | 5.2: "taken in its continuous modification (5.1), made predictable as the almost sure limit, along dyadic partitions, of the step integrands" |
| N01, "planned addition" | repaired | cited as StochasticCalculus §8.4 in 2.1, the Layer 2 Dependencies and the contract |
| N02, letters | repaired | α in 7.2, s_i in 9.1 |

The earlier question on measurability in the data (2.1) is answered by a route in the text: the bridge map is jointly continuous, the non-crossing event is jointly open in barriers and paths, Tonelli, division by Z > 0.

## C01 — The last API bullet of 8.1 says nothing as written

"Stationarity depends only on the law of h₀ − h₀(0)" is stated for a law ρ that 8.1 defines on functions with h₀(0) = 0, where h₀ − h₀(0) = h₀. If the intended fact is that a profile whose recentred law is a stationary ρ evolves with recentred law ρ, say that (it follows from the bullet on h + (κ/λ) log c, taken with c measurable at time t₀); otherwise the bullet can go.

## C02 — Stationarity in 8.1 compares a law on continuous functions with a field that 7.1 does not require to be continuous

ρ is a law on C([0, L]), while x ↦ h(t, x) − h(t, 0) is, by 7.1, only a predictable field defined almost surely at each point. Say "has the finite-dimensional laws of ρ", or ask for a version continuous in x (CS18's solutions lie in C([0, T̄], C(I)), CS2018 line 517). The two readings agree whenever a continuous version exists.

## C03 — Three works are cited in the text and listed in the References without a manifest entry

7.1 cites "Walsh" for existence, 8.1 "Mueller's theorem" for positivity, 8.3 is named after Hariya and Yor, and the References list all three, but the manifest has none of them. Record them (cited by locator alone is enough), or attribute through the texts that were read: DQS §2 for Walsh's integral, AKQ Theorem 3.1(iv) for Mueller's positivity, BCY Definition 1.7 for the Hariya–Yor process.

## C04 — The first API bullet of 4.1 holds by the definition

"The set of Airy sheet laws is invariant under the maps of condition 1" restates condition 1, which says the law itself is invariant, so it asks an implementer for nothing. Mark it as a sanity check or drop it.

## N01 — "a section this roadmap adds" is a hand-off phrase

In the contract for StochasticCalculus §8.4 the clause "a section this roadmap adds at the end of Layer 8" describes the change, not the mathematics; once the unit is written the contract can cite it like the other sections.

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.2 two forms (repaired) | x = y, k = 3, ℓ = 2; f = (2t, 0, 0), π ≡ 1 | all jump times x, value 0 in both forms; t₃ = t₂ = t₁ = 0, t₀ = 1, value 2 | forms agree | none |
| 3.2 two-sided motion (repaired) | s = −1, t = 2 | Var(B(2) − B′(1)) = 3 = t − s | standard | none |
| 3.2 Brownian Check | E max of two N(0, t) | ½ · E abs N(0, 2t) = √(t/π) | holds | none |
| 3.1 closure (repaired) | empty family; c = 0 with e = +∞ | sup ∅ = −∞ on the diagonal; 0 · ⊤ = 0 in `EReal` | nonempty needed, stated | none |
| 3.1 Dirichlet (headline 3) | (0,0), (1,1), (2,2); middle (0,1) | −2 = −1 − 1; 0 − 4 = −4 < −2 | holds | none |
| 3.1 E strictly finer | f_n(r) = max(0, 1 − nr) | nonincreasing and ≥ 0, so subadditive; sup over 0 < t − s ≤ 2 is 1; zero for t − s ≥ 1/n | holds | none |
| 1.2 kernel, s < t | u < 0 | abs K ≤ C² ∫_(−∞)^0 e^(u(t−s)) du = C²/(t − s) | holds | none |
| 1.2 one-point law (headline 1) | ℒ₁(t) ≤ s | A₁(t) ≤ √2 s + t² | F₂(√2 s + t²) | none |
| PS02 transpose | PS02 (4.8), first time later | sign −1, λ > 0; μ = −λ gives −∫_(−∞)^0 e^(μΔ) Ai Ai | transpose of K | none |
| 2.1 positivity (headline 2) | k = 1, flat barrier −1 | 1 − e^(−2) ≈ 0.865 | holds | none |
| 2.1 weakly ordered data | x₁ = f(a), x_k = g(a) | x₁ − ε < f(a); x_k − kε > g(a) − (k + 1)ε | admissible for ε > 0, as AH23 | none |
| §8.4 route (repaired) | B(jδ) ∈ [0, ε/2), increment end in (−ε/4, 0] | next value in (−ε/4, ε/2); inside the block abs B < 3ε/4 | invariant kept, bound positive | none |
| 4.1 one-point law | S(x, y) | law of A₁(y − x) − (y − x)² | F₂ after adding (y − x)² | none |
| 4.2 skew sign | one-point law of both sides | right side: s^(1/3)T − (y − x + sc)²/s + correction; correction must be [(x − y − sc)² − (x − y)²]/s | DOV right, Dau23 misprint | none |
| 4.2 rescalings | Dirichlet metric | ε · ε^(−1) = 1; q · q^(−4)/q^(−3) = 1 | fixed | none |
| 4.3 parabola | n uniform pieces | −Σ(2i − 1)²/n³ = −(4n² − 1)/(3n²), decreasing to −4/3 < −1 | not a geodesic | none |
| 4.3 restriction and concatenation | partition through the cut points | a strict drop on a subinterval gives a partition sum below e(p; q) | holds | none |
| 5.1 independence of 𝓕₀ | φ₁, φ₂ after t₀, A ∈ 𝓕₀ | E[e^(i(aW(φ₁) + bW(φ₂))) 1_A] factorises for all a, b | joint independence | none |
| 5.1 dyadic variation | 2ⁿ intervals | mean 2^(n/2)√(2/π), variance 1 − 2/π | unbounded | none |
| 5.2 self-integral (repaired) | g = M_r([0, 1]) | ½(M₁² − 1); variance ¼ · 2 = ½ = ∫₀¹ r dr | holds | none |
| 5.3 Wick square (headline 6) | G = W(h)h | E[W(h) · W(h)F] = E F + E[W(h) Σ⟨h, e_j⟩∂_jF] | S = W(h)² − 1 | none |
| 5.3 agreement with Walsh | F past, h future | D_h(FΦ) = F Σ⟨h, e_j⟩∂_jΦ since D_hF = 0 | S = F W(h) | none |
| 6.1 weak form (headline 4) | u′ = μu at 0, νu at L | ∫u′w′ = νu(L)w(L) − μu(0)w(0) − ∫u″w, so q(u, w) = −∫u″w | sign convention right | none |
| 6.1 coercivity | (abs μ + abs ν)ε ≤ ½ | q + c‖u‖² ≥ ½‖u′‖² + ½‖u‖² | holds | none |
| 6.1 convergence | tail λ_n ≥ Λ ≥ 0, t ≥ t₁ | ≤ C · sup over λ ≥ Λ of e^(−λt₁/2)(λ + c) → 0 | uniform | none |
| 7.1 / 8.1 uniqueness | CS18 Proposition 2.7 | unique in the class (2.11); 7.1 has no moment condition | attribution too wide | R01 |
| 7.2 kernel | ∫ q_t | (2πt√α)^(−1) √(2παt) √(2πt) = 1 | normalised | none |
| 7.2 first order | ς = δ₀, plane | k has logarithmic singularities at 0 and x, in L¹ ∩ L² | W(k) defined | none |
| 8.1 Hopf–Cole | h = (κ/λ) log Z | (κ²/(2λ))(Z_x/Z)² cancels; noise (κ/λ)β = σ | β = λσ/κ | none |
| 8.1 half shift | σ = 0, μ = ν = c | h = cx + c²t/2, slope c = u − ½ | as stated | none |
| 8.2 crossover | log(z/p) + T/24 ≤ s | z ≤ p e^(s − T/24); ACQ scaled form F_T(T^(1/3)s) | as stated | none |
| 8.3 integrability (headline 5) | Cauchy–Schwarz, Jensen | second factor (e^(4v²L))^(1/2) = e^(2v²L); E e^(−2mD(s)) = e^(4m²s) | finite | none |
| 8.3 drift form | drifts −v, v | densities multiply to e^(−v(B₁(L) − B₂(L))) e^(−v²L) | BCY (9) | none |
| 8.3 u + v = 0 | v = −u | 𝒲 = e^(uB₁(L)) e^(−uB₂(L)), mean e^(u²L) | drifts u, −u | none |
| 9.1 mean | factors on disjoint slabs | product of heat kernels = g_(t−s)(y − x) × bridge density | holds | none |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | StochasticCalculus §1.4 | yes, on main | yes | bridge law and covariance |
| 2.1 | StochasticCalculus §6.2 | yes, on main | yes | `P(∃ s ≤ t, B_s ≥ a) = 2P(B_t ≥ a)` |
| 2.1 | StochasticCalculus Layer 8 | yes, on main | yes | Cameron–Martin equivalence on finite horizons |
| 2.1, Layer 2 Dependencies | StochasticCalculus §8.4 | not on main: the unit this design adds | statement and route are in the contract | Layer 8 ends at 8.3 and the supplier names no 8.4, so the id is free; the supplier's Wiener space is C(ℝ≥0, ℝ), the generality of the statement |
| contract of §8.4 | StochasticCalculus §6.1 | yes, on main | yes | restart at deterministic times |
| contract of §8.4 | StochasticCalculus §6.2, Layer 8 | yes, on main | yes | reflection; Cameron–Martin density |
| 3.2 | StochasticCalculus §1.2, §1.3 | yes, on main | yes | Wiener space, filtered Brownian motion |
| 5.2 | StochasticCalculus §§3.1–3.2 | yes, on main | yes | predictable measure and Brownian integral |
| 5.3 | WienerChaosAndMalliavinCalculus §1.1, §§4.1–4.3, §5.1 | yes, on main | yes | isonormal processes, derivative, divergence |
| 8.3 | StochasticCalculus §1.2, Layer 8 | yes, on main | yes | Wiener measure, Cameron–Martin |
| 9.1 | StochasticCalculus §1.4 | yes, on main | yes | bridge law |

The citations of 1.2 (SpecialFunctionsAiry, DeterminantalPointProcesses, SpatialPointProcessFoundations, RandomMatrices) are unchanged since the first review resolved them; the four roadmaps are on main.

## Duplication and overlap

Searched by object on main and at the heads of the open roadmap pull requests: directed landscape, Airy sheet, Brownian Gibbs, Airy line ensemble, directed metric, last passage, space-time white noise, Walsh integral, martingale measure (only the finance sense occurs), Robin heat kernel, Hopf–Cole (only the deterministic transform of HamiltonJacobiAndConservationLaws), Hariya–Yor, continuum polymer, full support of Wiener measure. No second owner. The board's package list has no package on these subjects. GaussianMarkovRandomFieldsAndTheSPDELink uses white noise as an isonormal process through the same Tau Ceti carrier and plans no space-time integral.

Overlap check: read WienerChaosAndMalliavinCalculus, DysonBrownianMotion, MalliavinSteinAndFourthMoment (and StochasticCalculus as supplier); nothing shared.

Dependency check output:

    candidate: KPZUniversalityClassDictionary is not in the merge order yet; checked as if placed after HigherTeichmullerTheoryDictionary (the intake inserts it when its design is accepted)
    depcheck: 29 roadmaps, 119 edges, 0 problem(s)

## Copyright and sources

Source independence: 27 passages compared with 13 sources, none shared beyond what a definition forces (longest common run 14 words, the opening of DDV Definition 3.1 at DDV2024 line 718); largest share QRV2022, 14 of 89 locators in the layers; contents compared with QRV2022 (its sections 2–3 against 5.1, 5.3 and 7.2, which Layers 5–7 interleave with the Walsh integral, the heat kernels and 7.1): independent.

Research link: The sections are the vocabulary in which Dauvergne 2025 (geodesic networks), Das–Dauvergne–Virág 2026 (large deviations), Aggarwal–Huang 2025 and 2026 (Airy line ensemble), Quastel–Ramírez–Virág 2025 and Barraquand–Corwin–Yang 2024 state their main theorems; rests on the README's Downstream consumers and the sources read.

## Verified sound

- Sampled targets, each read at its locators: 1.1 (CH14 Definition 2.1); 1.2 (AH21 Definitions 2.6–2.7, AH23 Definitions 2.3–2.4, CH14 Theorem 3.1, PS02 (4.8)); 2.2 (CH14 Definition 2.2, AH23 Definition 2.2); 3.2 (DOV (1), Dau23 (13), DV21 (1.2)); 4.1 (DOV Definition 1.2, p. 5, Remark 8.1, Proposition 8.2); 4.3 (DDV (1.3), Dau23 (2), (10) and p. 3); 5.2 (DQS (2.1), (2.5), Propositions 2.5–2.6); 5.3 (QRV Definitions 8 and 10, Proposition 12, Lemma 25); 6.1 (BCY Definition 4.1, (100)–(101), CS18 Definition 2.5); 7.1 (AKQ (14)–(15), Theorem 3.1, QRV (18), Theorem 6, CS18 Proposition 2.7); 7.2 (QRV Definitions 1 and 34, (2)–(4), (18), Theorem 4); 8.1 (BCY §1.4, CS18 Remark 2.6, ACQ (1.4)–(1.6), QRV (12)–(13)); 8.2 (QRV Theorem 5, ACQ (1.9)–(1.13), Corollary 1.3, Proposition 1.4); 8.3 (BCY Definition 1.7, (8)–(9), Theorem 1.8); 9.1 (AKQ Definition 4.1, Lemma 4.2, §§5.1–5.2). Also 2.1 (CH14 Definition 2.3, AH23 Definition 2.1), 3.1 (DDV Definition 3.1, §3 p. 17, DV21 §1.3, Example 1.6) and 4.2 (DOV Definitions 1.4 and 10.1, Lemma 10.2, Corollary 10.7, DDV Definition 3.2, (1.1)–(1.2), Dau23 Definition 2.1, Lemma 2.2). One dropped hypothesis (R01). The author flagged no locator as unverified.
- Library at the pins, 8 Mathlib and 26 Tau Ceti declarations found under the cited names: `ContinuousMap.measurableSpace` and `ContinuousMap.borel_eq_iSup_comap_eval` (Mathlib `MeasureTheory/Constructions/BorelSpace/ContinuousMap.lean`); `ProbabilityTheory.IsBrownianReal`, indexed by `ℝ≥0` with almost sure continuity (`Probability/BrownianMotion/Basic.lean`); `ProbabilityTheory.cond`; `MeasureTheory.Filtration.predictable` (`Probability/Process/Predictable.lean`); `MeasureTheory.Measure.tilted`; `ProbabilityTheory.gaussianPDFReal`; `jacobiTheta₂_functional_equation`. `TauCeti.IsDeterminantal` has the fields `ae_det_nonneg` and the factorial-moment identity on windows of compact closure (`Probability/Determinantal/PointProcess.lean`); `TauCeti.standardBrownianBridgeMeasure` is the image of `TauCeti.wienerMeasure` on `C(unitInterval, ℝ)` (`Probability/BrownianMotion/Bridge/Standard.lean`); `TauCeti.gaussianL2 W P` is the submodule of `L²(P)` of classes measurable for `TauCeti.isonormalSigma W`, so "= ⊤" in 5.3 is meaningful (`Probability/Malliavin/Isonormal.lean`); `TauCeti.heatKernel t x = (4πt)^(−n/2) exp(−‖x‖²/(4t))` (`Analysis/PDE/HeatKernel/Basic.lean`); `IsCoercive.formOperator` and `IsCoercive.exists_hilbertBasis_formOperator` (`Analysis/InnerProductSpace/Variational/Form/Operator.lean`); the Itô, Sobolev-interval, Rellich–Kondrachov, slab, Neumann-eigenvalue, Gauss–Weierstrass and Girsanov names of the contract all exist.
- Principles: no gap token in the README, no algorithm, no layer named after a source; the order is forced inside each strand (1 → 2; 1, 3 → 4; 5, 6 → 7 → 8, 9) and free between them, as the Summary says.
- Lean form: not available (this lane does not elaborate); the design has no `Suggested.lean`, so there was no padding probe.
- Headline theorems: the six of the Summary are stated with the same hypotheses in 1.2, 2.1, 3.1 with 4.3, 6.1, 8.3 and 5.3.
- Downstream use: geodesic networks of the directed landscape (Dau23, from Downstream consumers), 4 clauses: ℝ⁴↑ → Conventions; directed landscape → 4.2 (Airy sheet 4.1, last passage 3.2, parabolic ensemble 1.2); geodesic → 4.3; network graph → 4.3.
- Downstream use: the rate-one ensemble has the Brownian Gibbs property (CH14 Theorem 3.1), 3 clauses: ensemble ℒ → 1.2; avoiding law → 2.1 (positivity through StochasticCalculus §8.4); conditional law given 𝓕_ext → 2.2.
- Downstream use: the Hariya–Yor law is stationary for the open KPZ equation (BCY Theorem 1.8), 4 clauses: the law → 8.3; Hopf–Cole solution with Robin data → 8.1, 7.1, 6.1; Walsh integral and noise filtration → 5.2, 5.1; "the solution" in the stationarity clause → 8.1, which ranges over a wider class than the source's (R01).

## Not verifiable

- AH21 Definition 2.6 and AH23 Definition 2.3: the displays are damaged in the extractions (the integral signs and the minus sign of the second branch are lost); the exponent and the two ranges were read there, and the sign was confirmed from PS02 (4.8).
- Walsh (1986), Hariya–Yor (2004) and Mueller (1991) are not in the manifest (C03); nothing was checked against them.
- Automatic checks set aside as false positives: the lead that StochasticCalculus has no §8.4 is the unit this design adds, not a broken citation.

## Source issues

- **Misprint** in Dau2023 at Lemma 2.2, item 4, printed page 14: the source says the skew correction is s⁻¹[(x − y)² − (x − y − sc)²]; it should be s⁻¹[(x − y − sc)² − (x − y)²], as in DOV Lemma 10.2; affects nothing.
- **Misprint** in BCY2023 at Definition 4.1, the display before (100), printed page 40: the source says the condition at x = L is on ∂_x h and equals νZ(t, 0); it should be ∂_x Z(t, x) at x = L equals νZ(t, L); affects nothing.
- **Misprint** in AKQ2014 at Definition 4.1, (24), and at the display of §5.1, printed page 16: the source says the factors are Z(t_j, x_j; t_(j+1), t_(j+1)); it should be Z(t_j, x_j; t_(j+1), x_(j+1)); affects nothing.

## For the human reviewers

- Scope: the roadmap is a dictionary; it proves no theorem of the papers it serves, and its six headline statements are elementary facts about the definitions (README Summary). Sources are 14 refereed articles, all read on arXiv.
- Scope: BCY Theorem 1.8, the statement 8.3 serves, is proved in its source only modulo a conjecture (BCY2023 line 396); the roadmap leaves it outside.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "71ab6ae5c8cfca5a1fb1c1569ca586d237e4ff81", "job": "REV-DESIGN-KPZUniversalityClassDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
