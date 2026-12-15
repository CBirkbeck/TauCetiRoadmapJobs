<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34902#issuecomment-7726953318 -->
Review (claude) of 7256e88

Verdict: needs_changes

**Source independence:** 24 passages compared with 11 sources, none shared beyond what a definition forces (longest common run 14 words, the opening of DDV Definition 3.1 at DDV2024 line 718, a formula-bound definition); largest share QRV2022, 18 of 113 source mentions; contents compared with QRV2022 (its sections 2–7 against Layers 5 and 7): independent.

**Research link:** The sections are the vocabulary in which Dauvergne 2025 (geodesic networks), Das–Dauvergne–Virág 2026 (large deviations), Aggarwal–Huang 2025 and 2026 (Airy line ensemble), Quastel–Ramírez–Virág 2025 and Barraquand–Corwin–Yang 2024 state their main theorems; rests on the README's Downstream consumers and the sources read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) In 3.2 the supremum over càdlàg paths with π(x) = k is not the jump-time supremum when x = y and k > ℓ

   An implementer who takes the "equivalently" sentence of 3.2 as the definition gets a different function from the one the rest of the section uses, and the Recursion and one Check then fail as stated.

   The first display defines the value as a supremum over jump times `x = t_k ≤ ⋯ ≤ t_(ℓ−1) = y`. At x = y all jump times equal x, so the value is 0 for every k ≥ ℓ. The next sentence says the value is "equivalently" the supremum over nonincreasing càdlàg `π : [x, y] → ⟦ℓ, k⟧` with π(x) = k and π(y) = ℓ. For x = y and k > ℓ no such π exists, and the supremum is −∞. For x < y the condition π(x) = k, with right continuity, also forbids leaving line k at time x, so the supremum is the same but is not attained. Instance: three lines on [0, 1] with f₃ = f₂ = 0 and f₁(t) = 2t. The jump-time form gives `f[(0, 3) → (1, 1)] = 2`, attained at t₂ = t₁ = 0, and the Recursion bullet needs `f[(0, 3) → (0, 2)] = 0` at y = 0. The path form gives `f[(0, 3) → (0, 2)] = −∞`, and the maximum in the Recursion is then not attained. The Check "with f₂(t) = t and f₁(t) = 2t it is 2, attained by switching at time 0" is likewise an attained maximum only in the jump-time form. The endpoint conditions are not Dau23's: Dau23 (13) takes any nonincreasing càdlàg π into ⟦m, n⟧ and sets the jump time to y when the set `{t : π(t) < i}` is empty (Dau2023 lines 623–632); DOV (1) has the endpoint conditions, without right continuity (DOV2022 line 47).

   Smallest change: in the "equivalently" sentence drop "with π(x) = k and π(y) = ℓ" and add Dau23's convention, "with `t_(i−1) = inf{r : π(r) < i}`, and `t_(i−1) = y` when no such r exists". On the instance above the constant path π ≡ 1 then has t₂ = t₁ = 0 and length 2, and at x = y every path has length 0, so the two forms agree.

2. **F02** (P2) Existence and uniqueness of mild solutions on [0, 1] is attributed to CS18 Proposition 2.7 without its hypothesis A, B ≥ 0

   A reader of 8.1 concludes that the stationarity notion is non-vacuous for all real u, v on the strength of CS18, and a consumer would cite that proposition for parameters it does not cover.

   In 7.1 the closing sentence of the four-parameter paragraph reads "existence and uniqueness of mild solutions (CS18 Proposition 2.7; Walsh)", and in 8.1 the stationarity bullet reads "that a solution exists and is unique is CS18 Proposition 2.7, outside". CS18 Proposition 2.7 begins "Let A, B ≥ 0" (CS2018 line 512). In the Robin data of the Conventions that is μ = A ≥ 0 and ν = −B ≤ 0, that is u ≥ ½ and v ≥ ½ in BCY's parameters, while 8.1 and 8.3 are stated for all real u, v. BCY cites the proposition together with a second source, by Parekh, for the general statement (BCY2023 line 3057).

   Smallest change: in both sentences write "CS18 Proposition 2.7 for A, B ≥ 0; for general Robin data see the references in BCY after (101)". No statement of the roadmap changes, since the definition quantifies over solutions.

**Summary.** The design is sound in its mathematics and its supply: every sampled locator was read at the source, every cited library declaration and supplier section resolves, and the dependency check is clean. Two findings block: the path form of the last passage value in 3.2 disagrees with the jump-time form when x = y and k > ℓ, and existence and uniqueness for the open stochastic heat equation is attributed to a proposition of CS18 that assumes A, B ≥ 0. There are seven small corrections and two format notes, none blocking.

## C01 — The closure of directed metrics under suprema in 3.1 needs a nonempty family

The API bullet of 3.1 says directed metrics of positive sign are closed "under pointwise suprema of families", and those of negative sign under infima. The supremum of the empty family is the constant −∞, which is ⊥ in `EReal`: it is not 0 on the diagonal and lies outside (−∞, +∞]. Say "nonempty families". For a nonempty family the diagonal value is sup 0 = 0 and the triangle inequality passes to the supremum.

## C02 — The two-sided Brownian motions of 3.2 are not Mathlib's `ProbabilityTheory.IsBrownianReal`

3.2 defines Brownian last passage with "independent two-sided standard Brownian motions on ℝ" and lists `ProbabilityTheory.IsBrownianReal` as what it needs. That structure is indexed by `ℝ≥0` (Mathlib `Probability/BrownianMotion/Basic.lean`, `structure IsBrownianReal (X : ℝ≥0 → Ω → ℝ)`). Say how the two-sided motion is read: for instance B(t) for t ≥ 0 and B′(−t) for t < 0, with B, B′ independent Brownian motions; or restrict the definition to J = [0, ∞), which the Checks already use.

## C03 — The function form of the Skorokhod integral is in QRV Definition 10, not Definition 11

5.3 labels the third form "*Functions* (QRV Definition 11)". Definition 11 is "Projections" (QRV2022 line 576); the passage on random functions is the last sentence of Definition 10 (QRV2022 lines 567–568). Cite Definition 10 for both the measure and the function form, here and in the manifest's locator.

## C04 — BCY Theorem 1.8 is proved modulo Conjecture 4.2 for all real u, v

8.3 says the theorem is "proved there for part of the parameter range modulo their Conjecture 4.2, with u + v ≥ 0 due to earlier work". The theorem is stated for any u, v ∈ ℝ and proved modulo the conjecture for all of them (BCY2023 line 396); the earlier unconditional result is for u + v ≥ 0 and L = 1 (BCY2023 lines 463–464). Say: "proved there modulo their Conjecture 4.2; unconditional for u + v ≥ 0 and L = 1 by earlier work".

## C05 — AKQ Lemma 4.2 and Definition 4.1 are the point-to-line statements from the origin

The *Mean* Check of 9.1 carries the label "(AKQ Lemma 4.2)" on a point-to-point statement; the lemma is for the point-to-line polymer, weighted by `Z(0, 0; 1, ∗)` (AKQ2014 lines 566–569). Likewise AKQ Definition 4.1 starts at (0, 0), while 9.1 states it from (x, 0). Say "the point-to-point analogue of AKQ Lemma 4.2" and "AKQ Definition 4.1, stated there from the origin". The Check itself is correct.

## C06 — The route of the planned full-support statement uses a small-ball bound that StochasticCalculus §6.2 does not state

The supplier contract cites §6.2 for "the positive probability that a Brownian path stays within ε of 0 up to time T". §6.2 states reflection, `P(∃ s ≤ t, B_s ≥ a) = 2P(B_t ≥ a)`, and the mean exit time K² − x² of (−K, K). Reflection with a union bound gives `P(sup |B| < ε) ≥ 1 − 4P(B_T ≥ ε)`, positive only for ε large against √T; the exit mean gives positivity only for T < ε². For general ε and T the route also needs the restart of §6.1, applied over ⌈T/δ⌉ steps of length δ with ε large against √δ. Add §6.1 to the route, or name another one. The statement itself is true and belongs in that layer.

## C07 — The integrand M_r([0, 1]) in the last Check of 5.2 is predictable only through its continuous modification

5.1 gives r ↦ W_r(φ) as a pre-Brownian motion with a continuous modification; the Check of 5.2 integrates g(r, y) = M_r([0, 1]) without saying which version. An arbitrary version need not be predictable. Say "the continuous modification of 5.1". The value ½(M₁² − 1) is then correct.

## N01 — "Planned addition" is a design-stage phrase

Lines 229, 237, 313 and the contract paragraph speak of a "planned addition to Layer 8". At the package stage the unit is written, and the four places cite it by its id in StochasticCalculus like any other section.

## N02 — Two letters carry two meanings

t₀ is the initial time in 7.1 and the first time of a partition in 9.1; ν is the Robin datum at L in 6.1 and the anisotropy in 7.2. A reader of 9.1 or 7.2 alone is not misled, but another letter in one of each pair would help.

## Questions for the author

- 2.1, "Measurability in the data": the bullet claims a measurable kernel on admissible data with barriers in `C([a, b], [−∞, +∞])`. I did not find a source locator for it and did not write out a proof. Is the intended route "the map (data, path) ↦ indicator of the non-crossing event is jointly Borel, and Z > 0"? A sentence of route would help an implementer.

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2 kernel bound for s < t | ∫ over u < 0 of e^(u(t−s)) | 1/(t−s); bound C²/(t−s) | holds | none |
| 1.2 near-diagonal growth | Ai² averaged at −∞ is 1/(2π√v); ∫₀^∞ e^(−vδ)/(2π√v) dv | (4πδ)^(−1/2) | matches README | none |
| 1.2 non-Hermitian control | s > t, same x | K(s,x;t,x) > 0, K(t,x;s,x) < 0; 2 × 2 determinant K_Ai(x,x)² minus a negative product, positive | holds | none |
| 1.2 one-point law (headline 1) | m = 1, window (s, R] | k-th factorial moment ≤ (∫_s^∞ K_Ai(x,x))^k by Hadamard; series Σ (−1)^k/k! converges; {N(s,∞) = 0} = {A₁(t) ≤ s} | route complete | none |
| 1.2 laws of R₁, ℒ₁ | R₁ ≤ s; ℒ₁ ≤ s | A₁ ≤ s + t²; A₁ ≤ √2 s + t² | F₂(s + t²), F₂(√2 s + t²) | none |
| PS02 transpose | PS02 (4.8) at first time later | −∫_(−∞)^0 e^(μΔ) Ai Ai after μ = −λ; equals K with times swapped | transpose, as README says | none |
| 2.1 positivity (headline 2) | k = 1, f ≡ +∞, g ≡ −∞; flat barrier at −1 | Z = 1; Z = 1 − e^(−2) ≈ 0.865 | holds | none |
| 2.1 bridge variance | rate θ on [a, b] | θ(b−a)u(1−u) = θ(t−a)(b−t)/(b−a); θ/4 at the midpoint of [0, 1] | holds | none |
| 2.2 Brownian motion, Σ = {1} | Cov(X(t), B(r)) for r ≤ a and r ≥ b | r − r − 0 = 0; (t−a) − u(b−a) = 0 | independent of 𝓕_ext | none |
| 2.2 rate control | rate-2 motion at t = ½ of [0, 1] | conditional variance ½, bridge of rate 1 has ¼ | fails at rate 1, as stated | none |
| 3.1 extension by −∞ | p = r, q ≠ p; (p, r) not increasing, q = p | 0 ≥ −∞; −∞ ≥ 0 + (−∞) | directed metric | none |
| 3.1 closure under suprema | empty family | sup = −∞, diagonal not 0 | fails | C01 |
| 3.1 E finer than compact convergence | f_n(r) = max(0, 1 − nr) | subadditive; sup of f_n(t−s) over 0 < t−s ≤ 2 is 1 | holds | none |
| 3.1 Dirichlet Checks (headline 3) | (0,0),(1,1),(2,2); middle point (0,1) | −2 = −1 − 1; 0 + (−4) = −4 < −2 | holds | none |
| 3.2 two forms of the value | x = y, k > ℓ; three lines 0, 0, 2t | jump-time form 0, path form −∞; value 2 attained only in jump-time form | forms differ | R01 |
| 3.2 two-line Checks | (2t, t); (t, 2t) | 1 + r, max 2 at r = 1; 2 − r, max 2 at r = 0 | holds | none |
| 3.2 Brownian Check | E max of two independent N(0, t) | √(t/π) | holds | none |
| 4.1 scale law | (S_σ)_τ | στ S(x/(σ²τ²), y/(σ²τ²)) | S_(στ) | none |
| 4.2 one-point law | scale σ = (t−s)^(1/3) | σT − (y−x)²/σ³ = (t−s)^(1/3)T − (y−x)²/(t−s) | DDV (1.1) | none |
| 4.2 skew sign | x = y = t = 0, s = c = 1 | DOV: L(0,0;1,1) + 1, law F₂; Dau23 as printed: L(0,0;1,1) − 1, law F₂(· + 2) | README right, Dau23 misprint | none |
| 4.2 Dirichlet under rescalings | L_ε; 1:2:3 | ε · ε^(−1) d = d; q · q^(−4)/q^(−3) = 1 | fixed | none |
| 4.3 parabola | uniform partition of [0, 1], n pieces | −Σ(2i−1)²/n³ = −(4n²−1)/(3n²) → −4/3 < −1 | not a geodesic | none |
| 5.1 dyadic variation | 2ⁿ intervals | mean 2^(n/2)√(2/π); variance 1 − 2/π | unbounded | none |
| 5.2 self-integral | g = M_r([0,1]) | ½(M₁² − 1), mean 0, variance ½ = ∫₀¹ r dr | holds | C07 |
| 5.3 Wick square (headline 6) | G = W(h)h, ‖h‖ = 1 | E[W(h)²F] = E F + E[W(h) Σ⟨h,e_j⟩∂_jF] | S = W(h)² − 1 | none |
| 5.3 σ(W)-measurability | S + Y, Y centred independent | E[YF] = 0 | uniqueness needs the clause | none |
| 6.1 coercivity | trace inequality with ε(|μ|+|ν|) ≤ ½ | q + c‖·‖² ≥ ½‖u′‖² + ½‖u‖² | coercive | none |
| 6.1 Robin sign (headline 4) | u = e^(cx), μ = ν = c; ν = −c | q(u,w) = −c²⟨u,w⟩; ce^(cL) ≠ −ce^(cL) | eigenvalue −c², factor e^(c²t/2) | none |
| 6.1 heat kernel normalisation | g₁(0); `TauCeti.heatKernel 1 0` | (2π)^(−1/2) ≈ 0.399; (4π)^(−1/2) ≈ 0.282 | g_t = heatKernel (t/2) | none |
| 7.1 existence attribution | CS18 Proposition 2.7 at A < 0 | hypothesis A, B ≥ 0 | not covered | R02 |
| 8.1 Hopf–Cole algebra | h = (κ/λ) log Z | (κ/2)h_xx + (λ/2)h_x² = (κ²/(2λ))Z_xx/Z; noise coefficient (κ/λ)β = σ | β = λσ/κ | none |
| 8.1 half shift | σ = 0, μ = ν = c, h₀ = cx | h = cx + c²t/2, slope c = u − ½ | as stated | none |
| 8.2 reparametrisation | log(z/p) + T/24 ≤ s | z ≤ p e^(s − T/24) | F_T(s) = F_KPZ(T, p(T,0)e^(s−T/24)) | none |
| 8.3 integrability (headline 5) | Cauchy–Schwarz; Jensen for 2m ≥ 1 or ≤ 0; 0 < 2m < 1 | second factor e^(2v²L); E A^(2m) ≤ L^(2m−1)∫₀^L e^(4m²s) ds; A^(2m) ≤ 1 + A, E A = e^L − 1 | finite | none |
| 8.3 drift form | Cameron–Martin densities for drifts −v, v | product e^(−v(B₁(L)−B₂(L))) e^(−v²L) | constants differ by e^(v²L), BCY (9) | none |
| 8.3 u + v = 0 | 𝒲 = e^(uB₁(L)) e^(−uB₂(L)) | E𝒲 = e^(u²L); drifts u and −u | holds | none |
| 9.1 β = 0 | Z = g | bridge densities; Z(x,0;1,∗) = 1 | holds | none |
| planned full support | ε small against √T | 1 − 4P(B_T ≥ ε) ≤ 0 | route needs restart | C06 |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | SpecialFunctionsAiry §1.1 | yes | yes | definition of Ai |
| 1.2 | SpecialFunctionsAiry §3.4 | yes | yes | expansion of Ai(−z); bounded with continuity |
| 1.2 | SpecialFunctionsAiry §3.6 | yes | yes | tail bound on [0, ∞) |
| 1.2 | SpecialFunctionsAiry §8.5 | yes | yes | Airy kernel and bounds |
| 1.2 | DeterminantalPointProcesses §1.1 | yes | yes | Hadamard for positive semidefinite kernels |
| 1.2 | DeterminantalPointProcesses §2.1 | yes | yes | count form; the note on non-Hermitian kernels is in its Scope section |
| 1.2 | SpatialPointProcessFoundations §1.1 | yes | yes | point measures and counts |
| 1.2 | RandomMatrices §8.4 | yes | yes | F₂ as a Fredholm series, trace bound in its Checks |
| 2.1 | StochasticCalculus §1.4 | yes | yes | bridge law and covariance |
| 2.1 | StochasticCalculus §6.2 | yes | yes | reflection, used by a Check |
| 2.1, 2.2 | StochasticCalculus Layer 8 | yes | yes for Cameron–Martin; full support is the planned unit | C06 |
| 5.1 | WienerChaosAndMalliavinCalculus §1.1 | yes | yes | isonormal processes |
| 5.1 | StochasticCalculus §1.1, §1.3 | yes | yes | continuous modification, filtered Brownian motion |
| 5.2 | StochasticCalculus §§3.1–3.2 | yes | yes | predictable measure, Brownian integral |
| 5.3 | WienerChaosAndMalliavinCalculus §§4.1–4.3, §5.1 | yes | yes | chain rule for C¹ with bounded derivative; divergence |
| 8.3 | StochasticCalculus §1.2, Layer 8 | yes | yes | Wiener measure, Cameron–Martin density |
| 9.1 | StochasticCalculus §1.4 | yes | yes | bridge law |

## Duplication and overlap

No roadmap on main or open, and no package on the board, states the directed landscape, the Airy sheet, the Brownian Gibbs property, directed metrics, space-time white noise, a Walsh integral, a Robin heat kernel, the Hariya–Yor law or the continuum polymer (searched by object). DysonBrownianMotion names the Airy line ensembles as outside its scope; WienerChaosAndMalliavinCalculus lists the anticipating Skorokhod integral as beyond it; StochasticCalculus excludes SPDEs and infinite-dimensional noise. No roadmap or pinned file states full support of Wiener measure. Ownership against open pull requests was checked through the search of their heads.

Overlap check: read WienerChaosAndMalliavinCalculus, DysonBrownianMotion, MalliavinSteinAndFourthMoment (and StochasticCalculus as supplier); nothing shared.

Dependency check output:

    candidate: KPZUniversalityClassDictionary is not in the merge order yet; checked as if placed after HigherTeichmullerTheoryDictionary (the intake inserts it when its design is accepted)
    depcheck: 29 roadmaps, 119 edges, 0 problem(s)

## Copyright and sources

Source independence: 24 passages compared with 11 sources, none shared beyond what a definition forces (longest common run 14 words, the opening of DDV Definition 3.1 at DDV2024 line 718, a formula-bound definition); largest share QRV2022, 18 of 113 source mentions; contents compared with QRV2022 (its sections 2–7 against Layers 5 and 7): independent.

Research link: The sections are the vocabulary in which Dauvergne 2025 (geodesic networks), Das–Dauvergne–Virág 2026 (large deviations), Aggarwal–Huang 2025 and 2026 (Airy line ensemble), Quastel–Ramírez–Virág 2025 and Barraquand–Corwin–Yang 2024 state their main theorems; rests on the README's Downstream consumers and the sources read.

## Verified sound

- Sources: all 14 manifest texts opened; the 15 sampled targets checked at their locators, with one slip (C03), one dropped hypothesis (R02) and two loose attributions (C04, C05). The author flagged no locator as unverified. Printed pages confirmed for DOV pp. 3 and 5, DDV p. 17, Dau23 p. 3, AH23 p. 223.
- Library: 10 Mathlib and 26 Tau Ceti declarations opened at the pins; all exist with the stated meaning. `TauCeti.IsDeterminantal` has the field `ae_det_nonneg` and the factorial-moment identity on windows of compact closure (`Probability/Determinantal/PointProcess.lean`); `TauCeti.brownianBridgeMeasure` lives on `Set.Iic T → ℝ` and `TauCeti.standardBrownianBridgeMeasure` on `C(I, ℝ)` (`Probability/BrownianMotion/Bridge/`); `TauCeti.heatKernel t x = (4πt)^(−n/2) exp(−‖x‖²/(4t))` (`Analysis/PDE/HeatKernel/Basic.lean`); `IsCoercive.exists_hilbertBasis_formOperator` gives eigenvalues above −c, finitely many below each bound (`Analysis/InnerProductSpace/Variational/Form/Operator.lean`); `TauCeti.exists_isIsonormal` needs no separability.
- Supplier citations: 17 rows above, all resolved on main.
- Principles: no gap token, no algorithm, no source-ordered layer; the layer order is forced within each strand (1 → 2; 1, 3 → 4; 5, 6 → 7 → 8, 9) and free between strands, as the README says.
- Lean form: not available (this lane does not elaborate); the design has no `Suggested.lean`.
- Headline theorems: the six of the Summary each appear in a layer with the same hypotheses (1.2, 2.1, 3.1 with 4.3, 6.1, 8.3, 5.3).
- Downstream use: geodesic networks of the directed landscape (Dau23, from Downstream consumers), 4 clauses: ℝ⁴↑ → Conventions; directed landscape → 4.2 (Airy sheet 4.1, last passage 3.2, parabolic ensemble 1.2); geodesic → 4.3; network graph → 4.3.
- Downstream use: the rate-one ensemble has the Brownian Gibbs property (CH14 Theorem 3.1), 3 clauses: stationary ensemble and ℒ → 1.2; avoiding law → 2.1 (positivity through the planned StochasticCalculus unit); conditional law given 𝓕_ext → 2.2.
- Downstream use: the Hariya–Yor law is stationary for the open KPZ equation (BCY Theorem 1.8), 4 clauses: the law → 8.3; stationarity → 8.1; Hopf–Cole solution with Robin data → 8.1, 7.1, 6.1; Walsh integral and noise filtration → 5.2, 5.1. "Unique ergodic" is not provided and not claimed.

## Not verifiable

- AH21 Definition 2.6: the extraction of the display is OCR-damaged; the exponent and the two ranges were read, the sign of the second branch was taken from AH23 Definition 2.3 and PS02 (4.8), which agree.
- Walsh (1986), Hariya–Yor (2004) and Mueller (1991) are named for attribution only and are not in the manifest; nothing was checked against them.
- Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in Dau2023 at Lemma 2.2, item 4, printed page 14: the source says the skew correction is s⁻¹[(x − y)² − (x − y − sc)²]; it should be s⁻¹[(x − y − sc)² − (x − y)²], as in DOV Lemma 10.2; affects nothing.
- **Misprint** in BCY2023 at Definition 4.1, the display before (100), printed page 40: the source says the condition at x = L is on ∂_x h and equals νZ(t, 0); it should be ∂_x Z(t, x) at x = L equals νZ(t, L); affects nothing.

## For the human reviewers

- Scope: the roadmap is a dictionary; it proves no theorem of the papers it serves, and its six headline statements are elementary facts about the definitions (README Summary). Sources are 14 refereed articles, all read on arXiv.
- Scope: BCY Theorem 1.8, the statement 8.3 serves, is proved in its source only modulo a conjecture (BCY2023 line 396); the roadmap leaves it outside.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7256e88241d25eb78e3238619fa769f0badf00ba", "job": "REV-DESIGN-KPZUniversalityClassDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
