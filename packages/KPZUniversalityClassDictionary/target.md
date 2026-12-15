Verdict: design
Name: KPZUniversalityClassDictionary
Base: none
Owner: none

## Scope

This is a dictionary roadmap. It defines the objects that recent research papers on the Kardar–Parisi–Zhang (KPZ) universality class use to *state* their main theorems, each in the generality those papers need. With each definition it gives a few elementary facts and examples that show the formal definition is the intended one: a computed value, a degenerate case, agreement with a notion already in the library, a non-example. It proves no theorem of a paper.

Left out, as the filed text says:
- existence and uniqueness of solutions of the stochastic heat equation (SHE), of the Airy line ensemble, of the Airy sheet and of the directed landscape;
- positivity of SHE solutions;
- the Brownian Gibbs property of the Airy line ensemble;
- fluctuation laws, scaling limits, and the stationarity of the Hariya–Yor law for the open KPZ equation.

**What it owns.** Nineteen numbered sections in nine layers, each with its own *Needs* line so that a consumer can cite it alone. The numbering is a proposal. The layers are ordered by what the definitions need. There are two strands:
- Layers 1–4: line ensembles, last passage and the directed landscape.
- Layers 5–9: noise, the stochastic heat equation, the KPZ equation and the continuum polymer.

The two strands do not depend on each other.

- **Layer 1, line ensembles and Airy laws.**
  - §1.1 Line ensembles.
  - §1.2 The extended Airy kernel and the Airy line ensemble (stationary, parabolic, Brownian-Gibbs normalisation, the Airy₂ process).
- **Layer 2, bridge resampling.**
  - §2.1 Avoiding Brownian bridge ensembles.
  - §2.2 The Brownian Gibbs property.
- **Layer 3, directed metrics and last passage.**
  - §3.1 Directed metrics of positive and negative sign, and the space-time extension convention.
  - §3.2 Last passage values across a sequence of continuous functions, and Brownian last passage percolation.
- **Layer 4, Airy sheet and directed landscape.**
  - §4.1 The Airy sheet and Airy sheets of scale σ.
  - §4.2 The directed landscape and its rescalings.
  - §4.3 Path length, geodesics and geodesic networks of a space-time directed metric.
- **Layer 5, white noise and stochastic integrals.** (New, under the "No gaps" rule; see change 2.)
  - §5.1 White noise on a measure space, and space-time white noise with its filtration, martingale measure and cylindrical Wiener process.
  - §5.2 The Walsh stochastic integral.
  - §5.3 The Skorokhod integral in L¹ form.
- **Layer 6, heat kernels.**
  - §6.1 The Gaussian heat kernel on the line, and the Robin heat kernel on an interval.
- **Layer 7, mild solutions of the multiplicative SHE.**
  - §7.1 Itô–Walsh mild solutions on the line and on an interval with Robin data, with the four-parameter field.
  - §7.2 Wick-ordered (Skorokhod) mild solutions, including the planar equation with time-independent white noise. (New; see change 3.)
- **Layer 8, the KPZ equation.**
  - §8.1 Hopf–Cole solutions: general constants, narrow wedge, open interval, stationarity for the open equation.
  - §8.2 One-point laws: the KPZ crossover distributions.
  - §8.3 The Hariya–Yor law P^{u,v}_KPZ.
- **Layer 9, continuum polymer.**
  - §9.1 The continuum directed random polymer (point-to-point and point-to-line).

**Changes to the filed scope.**

1. **Two dependency defects in the filed order are fixed.**
   - *Robin kernel.* Filed Layer 4 (mild SHE) uses the Robin heat kernel p^B. Filed Layer 6 defines that kernel, but lists "Mild solution of the stochastic heat equation (this roadmap)" among its Needs. That is a cycle. Here the kernel comes first (§6.1) and depends on no SHE notion. That it is the kernel of the mild equation on [0, L] becomes a remark in §7.1.
   - *Directed metric.* Filed Layer 7 (directed metric) comes after the directed landscape (filed Layer 2), but the landscape entry already records "the associated directed metric convention". Here the directed metric is §3.1, ahead of last passage and the landscape. Its filed Check 3 (the extended landscape is a directed metric of negative sign) moves to §4.2.
2. **No roadmap plans a Walsh integral.** The filed Builds-on line cites "WienerChaosAndMalliavinCalculus (main), §7.2 and the planned Walsh integral".
   - WienerChaosAndMalliavinCalculus §7.2 is a prose target. It says that the Skorokhod integral of a process adapted to a *one-dimensional* Brownian filtration is its Itô integral. Its Beyond section plans no space-time integral.
   - StochasticCalculus "Scope and ownership" excludes general SPDEs and infinite-dimensional noise.
   - MonteCarloMultilevelAndSDESchemes, Beyond, records that no carrier for Hilbert-space-valued Wiener processes and their integrals exists in Mathlib, Tau Ceti or any roadmap.
   - A grep of every open roadmap pull request, of the board packages and of the board issues finds no Walsh integral, martingale measure or space-time white noise. So by the "No gaps" rule this roadmap states them itself, in §5.1–§5.2, before their first use.
   - The construction needs no Hilbert-valued theory. Dalang–Quer-Sardanyons, eq. (2.1), writes the integral as an L²-convergent series of one-dimensional Itô integrals against independent Brownian motions. Those integrals are StochasticCalculus §3.2.
3. **One of the two "mild SHE" papers needs a different equation.** Quastel–Ramírez–Virág (QRV) state their main Theorems 2, 3, 5 and 6 for the *planar Wick-ordered* heat equation ∂_t u = ½Δu + uξ. There ξ is white noise on ℝ² that does not depend on time. The mild form, their Definition 1, uses a Skorokhod integral in L¹ form (their Definitions 8 and 10). Their one-dimensional equation with space-time noise is also defined in Skorokhod form (Definition 34); Theorem 4 says it agrees with the Itô solution.
   - To state QRV's theorems the dictionary therefore needs the L¹ Skorokhod integral (§5.3) and Wick-ordered mild solutions (§7.2).
   - WienerChaosAndMalliavinCalculus §5.1 defines the divergence δ only on its L² domain, which is a narrower form. Under "One place per notion" §5.3 states the L¹ form and says that §5.1 is its L² case.
4. **No GaussianMultiplicativeChaos roadmap exists.** The filed CDRP entry needs "GaussianMultiplicativeChaos (proposed: chaos over Brownian path measures)". No roadmap on main, no open pull request, no board package and no board issue (open or closed) has that name or subject.
   - §9.1 defines the polymer by its finite-dimensional densities (Alberts–Khanin–Quastel (AKQ), Definition 4.1 and §5.1), which need only the four-parameter field of §7.1.
   - The randomized-shift (Gaussian multiplicative chaos) description is a theorem (QRV Theorem 3, and (15) in Theorem 4) and is left out.
5. **The Brownian Gibbs property is stated for every integer interval Σ.** Corwin–Hammond (CH14), Definition 2.2, is stated for any interval Σ ⊆ ℤ; the missing upper and lower neighbours are +∞ and −∞. The filed ℕ-only form is narrower.
   - Filed Check 1 ("a block of one curve with both barriers absent") cannot occur in an ℕ-indexed ensemble, because every block there has a lower neighbour. It is restated for Σ = {1}.
   - The bridges carry a variance rate σ² > 0, as in AH2023 Definitions 2.1–2.2 ("of variance σ"). CH14 uses rate 1 for 2^{−1/2}(A − t²); Dauvergne–Ortmann–Virág (DOV), Dauvergne 2023 Lemma 2.8, and Das–Dauvergne–Virág (DDV) §10.1 use rate 2 for the unscaled parabolic ensemble.
   - AH2023 Definition 2.1 also admits weakly ordered (touching) entrance and exit data, through a limit. §2.1 includes this as a named variant.
6. **SHE initial data may be random.** The Hariya–Yor law (§8.3) is used as initial data independent of the noise (BCY §1.4, notion of stationarity). The filed SHE entry allows only deterministic functions or measures. §7.1 allows initial data that are measurable at the initial time and independent of the later noise, as Corwin–Shen (CS18) Definition 2.5 does ("adapted to σ{Z₀, W|[0,T]}").
7. **Hopf–Cole is stated through h, so positivity is not an extra hypothesis.** §8.1 calls h a Hopf–Cole solution when Z = exp(λh/κ) is a mild solution with the matching constants. Then Z > 0 is automatic, and the existence of h (Mueller's positivity) remains a theorem that is left out. With narrow-wedge data h is defined only for t > t₀.
8. **The Robin heat kernel.**
   - It is defined for diffusivity ½, and for κ/2 by the time change p^κ_t = p_{κt}.
   - It is defined through the self-adjoint Robin Laplacian, not as "the" fundamental solution: the uniqueness in BCY (101) is a theorem. The design may choose the PDE characterisation as a predicate instead; see risk 3.
   - The filed suppliers do not supply it. PDE Layer 6 is the whole-space heat semigroup (§6.3). GeneralEllipticBoundaryProblems mentions the Robin problem only in a Check of its §5.2, about the index. SpecialFunctionsMathieu §3.1 treats separated Sturm–Liouville problems with Dirichlet and Neumann conditions only.
9. **Two forms of the crossover distribution.**
   - The filed F_KPZ(t, a) = P(z(t, 0) ≤ a), the law of z itself, is QRV's form (Theorem 5).
   - Amir–Corwin–Quastel (ACQ, (1.13)) define F_T(s) = P(F(T, X) + T/24 ≤ s), with Z = p·e^F as in (1.10).
   - §8.2 states both and the reparametrisation between them.
10. **The open-KPZ "stationary measure" is named for what it is.** BCY Definition 1.7 defines the measure P^{u,v}_KPZ. That B₁ under it is the stationary law of the open KPZ equation is BCY Theorem 1.8. BCY prove it modulo their Conjecture 4.2; for u + v ≥ 0 it is due to earlier work they cite. §8.3 therefore defines the Hariya–Yor law. §8.1 defines what "stationary for the open KPZ equation" means. The identification is a theorem and is left out.
11. **Wording fixes.**
    - Filed KPZ Check 2 says "with smooth deterministic forcing and σ = 0", which is self-contradictory. It is restated as σ = 0, and separately a smooth deterministic forcing ζ adds σζ.
    - Filed bridge Check 2 says "every path"; it should say "almost every path".
    - In the filed directed-landscape entry, "independence for disjoint time interiors" is DOV's form (disjoint open intervals), which covers abutting intervals. DDV Definition 3.2 writes closed disjoint intervals, which is weaker.
12. **Suppliers corrected.** The filed Builds-on line names PDE Layer 6 and GeneralEllipticBoundaryProblems.
    - What is used from PDE is the whole-line semigroup (§6.3) and the Sobolev space H¹(0, L) (Layer 1).
    - GeneralEllipticBoundaryProblems is a comparison only (change 8).
    - Further suppliers: HeatEquationOnTheLineAndWidder §1.1 (Gauss–Weierstrass integrals of measures of Gaussian growth), RandomMatrices §§8.3–8.4 (the one-time Airy point process and F₂), Tau Ceti's Brownian-bridge and isonormal carriers.

## Final targets

All nineteen are definitions with their elementary facts and Checks. Locators are to the versions read, listed in `sources.toml`. Every Check below was verified by hand in triage unless it says otherwise.

**Notation, fixed for the whole roadmap.** Sources disagree on notation, and the design records the table.
- A is the *stationary* Airy line ensemble (AH2021 A; CH14 A).
- R = A − t² is the *parabolic* ensemble. DOV, Dauvergne 2023 and DDV write A or 𝒜 for this.
- ℒ = 2^{−1/2} R is the rate-one Brownian-Gibbs normalisation (CH14 Theorem 3.1). AH2023 calls it the *scaled* parabolic Airy line ensemble 𝒮 (AH2023 Definition 2.4), and its abstract calls 𝒮 "the parabolic Airy line ensemble".

**T1.1 (§1.1) Line ensembles** (CH14 Definition 2.1).
- **Definition.** Let Σ ⊆ ℤ be an interval (finite or infinite) and Λ ⊆ ℝ an interval. Give X = C(Σ × Λ, ℝ) the compact-open topology, which is uniform convergence on compacts, and its Borel σ-algebra (Mathlib `ContinuousMap.measurableSpace`, which is `borel`).
  - A Σ-indexed line ensemble on Λ is a measurable map from a probability space to X. Its law is a probability measure on X.
  - It is *strictly ordered* (non-intersecting) if L_i(r) > L_j(r) for all i < j in Σ and all r ∈ Λ. This is a separate predicate, usually required almost surely.
- **Checks.**
  1. (filed) L_i(t) = −i is strictly ordered.
  2. (filed) Two equal constant curves form a line ensemble but are not strictly ordered.
  3. (filed) Restriction to a subinterval of Σ and a subinterval of Λ is continuous, hence measurable, and preserves strict ordering.
  4. The Borel σ-algebra of X is generated by the evaluations (Mathlib `ContinuousMap.borel_eq_iSup_comap_eval`). Its hypotheses hold: Σ × Λ is second countable and locally compact, and ℝ is second countable and regular. So the law of a line ensemble is determined by its finite-dimensional laws.
- **Needs.** Mathlib continuous maps, compact-open topology, `ContinuousMap.measurableSpace`.

**T1.2 (§1.2) The extended Airy kernel and the Airy line ensemble.**
- **Kernel.** K(s, x; t, y) is given by:
  - for s ≥ t: ∫₀^∞ e^{−λ(s−t)} Ai(x+λ) Ai(y+λ) dλ;
  - for s < t: −∫_{−∞}^0 e^{−λ(s−t)} Ai(x+λ) Ai(y+λ) dλ.

  Sources: AH2021 Definition 2.6, AH2023 Definition 2.3, and Prähofer–Spohn (PS2002) (4.8)–(4.10), written there in Fermi-field form with Ai(u − λ). Both integrals converge absolutely by the decay of Ai (SpecialFunctionsAiry §8.5).
- **Definition.** A *stationary Airy line ensemble* is an ℕ_{≥1}-indexed line ensemble A on ℝ with the following two properties (AH2021 Definition 2.7, AH2023 Definition 2.4, CH14 Theorem 3.1):
  - it is almost surely strictly ordered;
  - for every finite set T = {t₁ < ⋯ < t_m}, the counting process N_T = Σ_{i,j} δ_{(t_j, A_i(t_j))} on T × ℝ is a locally finite point measure, and it is determinantal with kernel K and reference measure (counting on T) ⊗ Lebesgue. "Determinantal" is DeterminantalPointProcesses §2.1, Tau Ceti `TauCeti.IsDeterminantal` with `TauCeti.PointMeasure`.
- **Derived objects.**
  - The parabolic Airy line ensemble R_i(t) = A_i(t) − t² (DOV §1).
  - The rate-one normalisation ℒ_i = 2^{−1/2} R_i (CH14 Theorem 3.1).
  - The Airy₂ process A₁, and the parabolic Airy₂ process R₁.
- **Checks.**
  1. (filed) At s = t, K is the Airy kernel ∫₀^∞ Ai(x+λ) Ai(y+λ) dλ, which is SpecialFunctionsAiry §8.5 `airyKernel`. So the one-time slice is the Airy-kernel point process of RandomMatrices §8.4, and P(A₁(t) ≤ s) = F₂(s) = det(I − K_Ai) on L²(s, ∞), by the void probability of RandomMatrices §8.3.
  2. (filed) K depends on s and t only through s − t, so a common time shift leaves the defining property unchanged.
  3. *Negative control: K is not Hermitian.* For s > t, K(s, x; t, x) > 0 > K(t, x; s, x): the integrands are e^{∓λ(s−t)} Ai(x+λ)², not identically zero. So none of DeterminantalPointProcesses' Hermitian-kernel theory (Layers 3–5) applies. Only the count-form definition of §2.1 is used, and its scope note on non-Hermitian space-time kernels is respected.
- **Needs.** §1.1; DeterminantalPointProcesses §2.1 (`TauCeti.IsDeterminantal`); SpatialPointProcessFoundations §1.1 (`PointMeasure`); SpecialFunctionsAiry §1.1 (Tau Ceti `Real.airyAi`) and §8.5; RandomMatrices §§8.3–8.4 (Check 1 only).

**T2.1 (§2.1) Avoiding Brownian bridge ensembles** (CH14 Definitions 2.2, first part, and 2.3; AH2023 Definition 2.1).
- **Definition.** Data:
  - k ≥ 1, a < b, and a variance rate σ² > 0;
  - strictly decreasing x⃗, y⃗ ∈ ℝ^k;
  - barriers f : [a, b] → ℝ ∪ {+∞} and g : [a, b] → ℝ ∪ {−∞}, continuous as maps to the extended reals, with f > g, f(a) > x₁, f(b) > y₁, g(a) < x_k and g(b) < y_k.

  Let W be the law of k independent Brownian bridges of rate σ², the i-th from (a, x_i) to (b, y_i). It is the image of Tau Ceti `standardBrownianBridgeMeasure` under the affine time–space change, or of `brownianBridgeKernel`. The avoiding law is W conditioned (Mathlib `ProbabilityTheory.cond`) on the open event NC = {f > B₁ > ⋯ > B_k > g on [a, b]}. The acceptance probability is a = W(NC) (CH14 Definition 2.3). The law is the avoiding law when a > 0. That a > 0 always holds under the clearance conditions is a lemma the design states, by full support of the bridge law in the uniform topology, or leaves out (risk 4).
- **Weakly ordered data** (Aggarwal–Huang 2023 (AH2023) Definition 2.1). AH2023 allows u, v in the closure W̄_k, so endpoints may coincide or touch a barrier. The law is then the weak limit, as ε → 0, of the laws with data u_j − jε and v_j − jε and lower barrier lowered by (k + 1)ε. AH2023 also asks non-intersection only on the open interval (a, b), which is the same as above for strict data. Existence of the limit is AH2023 Lemma 21.1 (printed p. 223). Its proof uses the monotone coupling of AH2023 Lemma 4.8 and a tightness estimate, so it is not elementary. The design states this variant with the existence of the limit as a hypothesis and leaves the lemma out. Note that AH2023 names the barriers the other way round from CH14: f is the lower barrier and g the upper.
- **Checks.**
  1. (filed) k = 1 with f ≡ +∞ and g ≡ −∞: NC is everything, and the law is the bridge law.
  2. (filed, corrected) Almost every path has the prescribed endpoints and is strictly ordered between the barriers.
  3. (filed) Translating all data and barriers by c translates every curve by c.
  4. Multiplying data and barriers by c > 0 maps the rate-σ² law to the rate-c²σ² law. With c = √2 this matches CH14's rate-1 statement for ℒ with the rate-2 statement for R (Dauvergne 2023 Lemma 2.8).
- **Needs.** §1.1; StochasticCalculus §1.4 (bridge law and endpoint kernel); Tau Ceti `TauCeti.standardBrownianBridgeMeasure`, `TauCeti.brownianBridgeKernel`; Mathlib `ProbabilityTheory.cond`.

**T2.2 (§2.2) The Brownian Gibbs property** (CH14 Definition 2.2; AH2023 Definition 2.2, "of variance σ"; rate-2 form in Dauvergne 2023 Lemma 2.8).
- **Definition.** Let Σ ⊆ ℤ and Λ ⊆ ℝ be intervals, σ² > 0, and L an almost surely strictly ordered Σ-indexed line ensemble on Λ. Then L has the Brownian Gibbs property of rate σ² if the following holds for every finite K = ⟦k₁, k₂⟧ ⊆ Σ and every a < b in Λ.
  - Let F_ext be the σ-algebra generated by L outside K × (a, b). It contains the endpoint values.
  - The conditional law of L restricted to K × [a, b] given F_ext is almost surely the avoiding law of §2.1 on [a, b], with entrance data L_K(a), exit data L_K(b), upper barrier L_{k₁−1} (+∞ if k₁ − 1 ∉ Σ) and lower barrier L_{k₂+1} (−∞ if k₂ + 1 ∉ Σ).
  - Formally, for every bounded measurable F, E[F(L|_{K×[a,b]}) | F_ext] equals the corresponding avoiding-law integral almost surely. Equivalently it can be stated through Mathlib `condExpKernel`.
- **Checks.**
  1. (filed, restated) For Σ = {1} both barriers are absent and the resampling law is the bridge law (§2.1 Check 1). A standard Brownian motion on Λ = [0, ∞) has the Brownian Gibbs property of rate 1. This follows from the Markov property and the bridge disintegration `ProbabilityTheory.IsPreBrownianReal.map_prodMk_eq_compProd_brownianBridgeKernel`; the design states it if the Markov step is available from StochasticCalculus §1.3, otherwise it drops it.
  2. (filed) Adding a common constant to all curves preserves the property (§2.1 Check 3).
  3. (filed) The resampled ensemble agrees with L outside K × (a, b), endpoints included, almost surely.
  4. L has the property at rate σ² if and only if cL has it at rate c²σ². So CH14's statement for ℒ and the rate-2 statement for R are the same.
  5. Non-example: the deterministic ensemble L₁ ≡ −1, L₂ ≡ −2 on [0, 1] fails it, since its conditional law is a Dirac mass, not a bridge law.
- **Needs.** §1.1, §2.1; Mathlib conditional expectation and `condExpKernel`; StochasticCalculus §1.3 (Check 1 only).

**T3.1 (§3.1) Directed metrics** (DDV Definition 3.1; Dauvergne–Virág (DV21) §1.3 and Example 1.6).
- **Definition.**
  - A directed metric of positive sign on a set X is e : X × X → ℝ ∪ {+∞} with e(x, x) = 0 and e(x, z) ≤ e(x, y) + e(y, z). Neither symmetry nor nonnegativity is asked.
  - e is of negative sign if −e is of positive sign. Then e takes values in ℝ ∪ {−∞} and satisfies the reverse triangle inequality.
  - Carrier: Mathlib `EReal`, with e ≠ ⊥ (positive sign) or e ≠ ⊤ (negative sign), so that no ⊤ + ⊥ arises.
  - **Space-time extension.** A function e on ℝ⁴↑ = {(x, s; y, t) : s < t} with the reverse triangle inequality on ℝ⁴↑ extends to a directed metric of negative sign on ℝ². Set it to 0 on the diagonal and −∞ on every other pair that is not time-increasing (DDV p. 17; DV21 Example 1.6).
- **Checks.**
  1. (filed) Every metric is of positive sign. e(x, y) = y − x on ℝ is of positive sign, neither symmetric nor nonnegative, with equality in the triangle inequality.
  2. (filed) On ℝ, e(s, t) = (t − s)² for s ≤ t and −∞ otherwise is of negative sign, since (a + b)² ≥ a² + b² for a, b ≥ 0. If one of the two pairs is not ordered, the right side is −∞.
  3. The extension rule is well defined: the reverse triangle inequality holds when one of the pairs leaves ℝ⁴↑, because that pair contributes −∞.
  4. The Dirichlet metric d(x, s; y, t) = −(y − x)²/(t − s) on ℝ⁴↑ (DDV (1.1)), once extended, is of negative sign. The step is a²/α + b²/β ≥ (a + b)²/(α + β) for α, β > 0 (Cauchy–Schwarz), with equality exactly when a/α = b/β.
- **Needs.** Mathlib `EReal`.

**T3.2 (§3.2) Last passage values** (DOV (1); Dauvergne 2023 (13)).
- **Definition.** Let f = (f_i)_{i∈I} be continuous functions on an interval, I ⊆ ℤ an interval, k ≥ ℓ in I and x ≤ y. Then

  f[(x, k) → (y, ℓ)] = sup Σ_{i=ℓ}^{k} [f_i(t_{i−1}) − f_i(t_i)]

  over x = t_k ≤ t_{k−1} ≤ ⋯ ≤ t_{ℓ−1} = y. Index decreases as time increases; line ℓ is the top line used.
  - *Path encoding.* Use nonincreasing càdlàg π : [x, y] → ⟦ℓ, k⟧ with π(x) = k and π(y) = ℓ, with jump times π_i = inf{t : π(t) < i} (Dauvergne 2023 (13)). The two encodings give the same value.
  - *Brownian last passage percolation.* f is a sequence of independent two-sided standard Brownian motions (DOV §1).
- **Checks.**
  1. (filed) For k = ℓ the value is f_k(y) − f_k(x).
  2. (filed) For f_i(t) = c_i t the value is (y − x) max_{ℓ≤i≤k} c_i.
  3. (filed) Adding a constant c_i to each f_i changes no value.
  4. (filed) The objective is continuous on the compact simplex of jump times, so the supremum is a maximum.
  5. Concatenation: f[(x, k) → (z, m)] ≥ f[(x, k) → (y, j)] + f[(y, j) → (z, m)] for x ≤ y ≤ z and k ≥ j ≥ m. Last passage is a directed metric of negative sign on ℝ × I (§3.1), the semidiscrete metric of DV21 (1.2).
- **Needs.** §1.1, §3.1; StochasticCalculus §1.2 (Wiener measure) or Mathlib `ProbabilityTheory.IsBrownianReal`; Mathlib compactness.

**T4.1 (§4.1) The Airy sheet** (DOV Definition 1.2, with Definition 8.1 and Remark 8.1; Dauvergne 2023 Definition 2.11; DV21 Definition 1.22).
- **Definition.** A law of a random continuous S : ℝ² → ℝ is an Airy sheet law if both of the following hold.
  1. S(· + t, · + t) has the law of S for every t ∈ ℝ.
  2. There is a coupling of S with a parabolic Airy line ensemble R (§1.2) such that:
     - S(0, ·) = R₁;
     - for every (x, y, z) ∈ ℚ_{>0} × ℚ², almost surely there is K with

       R[(−√(k/(2x)), k) → (z, 1)] − R[(−√(k/(2x)), k) → (y, 1)] = S(x, z) − S(x, y) for all k ≥ K.

  The Airy sheet of scale σ > 0 is S_σ(x, y) = σ S(x/σ², y/σ²) (DOV p. 5).
- **Remarks.** These are theorems and are left out:
  - existence and uniqueness of the law (DOV Theorem 1.3, Proposition 8.2);
  - the Busemann form of the coupling (DOV Remark 8.1);
  - the explicit construction for negative x by the flip R(−·) (Dauvergne 2023 Definition 2.11, DV21 §1.11).
- **Checks.**
  1. (filed) S₁ = S and (S_σ)_τ = S_{στ}.
  2. (filed) The defining difference vanishes for y = z, and is additive through an intermediate endpoint (it telescopes).
  3. (filed) Under the coupling, the row x = 0 has the law of R₁.
- **Needs.** §1.2, §3.2; Mathlib continuous maps and laws on `C(ℝ × ℝ, ℝ)`.

**T4.2 (§4.2) The directed landscape** (DOV Definition 1.4 and Definition 10.1; DDV Definition 3.2; Dauvergne 2023 Definition 2.1).
- **Definition.** A random continuous L : ℝ⁴↑ → ℝ is a directed landscape if all three of the following hold.
  1. For all t and s > 0, (x, y) ↦ L(x, t; y, t + s³) has the law of an Airy sheet of scale s.
  2. For time intervals with pairwise disjoint interiors, the restrictions L(·, t_i; ·, t_i′) are independent.
  3. Almost surely, L(x, r; y, t) = max_z [L(x, r; z, s) + L(z, s; y, t)] for all r < s < t and all x, y.
- **Rescalings.** These are definitions of maps; that L is invariant in law under the second is a theorem (DOV Lemma 10.2).
  - L_ε(x, s; y, t) = ε L(ε^{−1/2} x, s; ε^{−1/2} y, t) (DDV (1.2)).
  - The KPZ 1:2:3 transform: q L(q^{−2}x, q^{−3}s; q^{−2}y, q^{−3}t) (DOV Lemma 10.2, Dauvergne 2023 Lemma 2.2(5)).
- **Checks.**
  1. (filed) The metric composition law gives L(x, r; y, t) ≥ L(x, r; z, s) + L(z, s; y, t) for each fixed z.
  2. (filed) L₁ = L and (L_ε)_δ = L_{εδ}.
  3. (filed) The slice of duration one has the Airy-sheet law.
  4. (filed Layer 7 Check 3) Almost surely, L extended by §3.1 is a directed metric of negative sign on ℝ².
- **Needs.** §3.1, §4.1; Mathlib independence of σ-algebras and continuous maps on ℝ⁴↑.

**T4.3 (§4.3) Geodesics and geodesic networks** (Dauvergne 2023 §1, (1)–(2) and the definition of Γ and of the network graph on p. 3; DOV §12).
- **Definition.** Let e be a function on ℝ⁴↑ with the reverse triangle inequality, for example the directed landscape or the Dirichlet metric. Take a continuous path π : [s, t] → ℝ, and write π̄(r) = (π(r), r).
  - The length of π is the infimum over partitions s = t₀ < ⋯ < t_n = t of Σ e(π̄(t_{i−1}); π̄(t_i)).
  - π is a geodesic from p = π̄(s) to q = π̄(t) if its length equals e(p; q).
  - The geodesic network Γ(p; q) is the union of the graphs of all geodesics from p to q.
  - When there are finitely many geodesics, the network graph G(p; q) is defined. Its vertices are p, q and the branch points, and its edges are the geodesic segments between consecutive vertices (Dauvergne 2023 p. 3).
  - That Γ(p; q) is always such a finite graph in the landscape is a theorem, left out.
- **Checks.**
  1. Equivalence with the filed form. Assume the reverse triangle inequality. Then π is a geodesic if and only if e(p; q) = Σ e(π̄(t_{i−1}); π̄(t_i)) for every partition (Dauvergne 2023 (10)).
  2. (filed) If exactly one geodesic exists, Γ(p; q) is its graph.
  3. (filed) For the Dirichlet metric (§3.1 Check 4) the unique geodesic is the straight segment, by the equality case of Cauchy–Schwarz, and Γ(p; q) is that segment.
- **Needs.** §3.1; §4.2 for the main example.

**T5.1 (§5.1) White noise and space-time white noise.**
- **Definition.** White noise on a σ-finite measure space (R, μ) with separable L² is an isonormal process on L²(R, μ) (QRV §2.1; WienerChaosAndMalliavinCalculus §1.1, Tau Ceti `TauCeti.IsIsonormal`). It exists by `TauCeti.exists_isIsonormal`.
  - *Space-time white noise* on [0, ∞) × D, with D ⊆ ℝ a closed interval, is white noise for dt ⊗ dx.
  - Its *filtration* F_t is generated by the values W(1_{[0,s]×A}), for s ≤ t and Borel A, together with the null sets (Dalang–Quer-Sardanyons (DQS) §2.1).
  - Its *martingale measure* is M_t(A) = W(1_{[0,t]×A}) (DQS (2.5)).
  - Its *cylindrical Wiener process* is W_t(φ) = W(1_{[0,t]} ⊗ φ) for φ ∈ L²(D) (DQS Definition 2.1 and Proposition 2.5, with Q = Id).
  - The noise *after time t₀* is its restriction to [t₀, ∞) × D, with the filtration it generates.
- **Checks.**
  1. t ↦ W_t(φ) is a centred Gaussian process with covariance min(s, t)‖φ‖². It is pre-Brownian of rate ‖φ‖², and Brownian after the continuous modification of StochasticCalculus §1.1.
  2. For orthogonal φ and ψ the two processes are independent. This is the WienerChaosAndMalliavinCalculus §1.1 target `IsIsonormal.indepFun_iff`, which is not yet pinned; it can also be had directly from joint Gaussianity and zero covariance.
  3. The σ-algebras of the noise on time slabs with disjoint interiors are independent.
  4. Restricting space-time white noise on [0, ∞) × ℝ to [0, ∞) × [0, L] gives space-time white noise there.
- **Needs.** WienerChaosAndMalliavinCalculus §1.1 (Tau Ceti `IsIsonormal`, `isonormalSigma`); StochasticCalculus §1.1; Mathlib `MeasureTheory.Lp`, filtrations.

**T5.2 (§5.2) The Walsh integral.**
- **Definition.** Let g : [0, T] × D × Ω → ℝ be measurable for the product of Mathlib's `Filtration.predictable` with the Borel σ-algebra of D, and let E ∫∫ g² < ∞.
  - ∫₀^T ∫_D g(s, y) ξ(ds, dy) is the L² limit of the elementary integrals Σ ξ_i (M_{b_i}(A_i) − M_{a_i}(A_i)), with ξ_i bounded and F_{a_i}-measurable.
  - Equivalently it is the series Σ_j ∫₀^T ⟨g_s, v_j⟩ dW_s(v_j) over an orthonormal basis (v_j) of L²(D). That series is a sum of Brownian integrals of StochasticCalculus §3.2, converges in L², and does not depend on the basis (DQS (2.1)).
  - It agrees with Walsh's martingale-measure integral (DQS Proposition 2.6(a)).
  - A localised version (∫∫ g² < ∞ almost surely) is a design option.
- **Checks.**
  1. Elementary integrand: ∫∫ 1_F 1_{(a,b]}(s) 1_A(y) ξ = 1_F (M_b(A) − M_a(A)) for F ∈ F_a.
  2. Deterministic g gives W(g), the isonormal value.
  3. The Itô isometry E(∫∫ g ξ)² = E ∫∫ g², and the mean is zero.
- **Needs.** §5.1; StochasticCalculus §§3.1–3.2; Mathlib `Filtration.predictable`.

**T5.3 (§5.3) The Skorokhod integral in L¹ form** (QRV Definitions 8, 10, 11).
- **Definition.** Let ξ be white noise on (R, μ). Fix an orthonormal basis (e_n) of L²(μ) made of bounded functions, and write ξ_n = ⟨e_n, ξ⟩.
  - *Sequences.* A random sequence G = (G_n), measurable for σ(ξ_n) with G_n ∈ L¹, is Skorokhod integrable with integral S ∈ L¹ if E[S F(ξ₁, …, ξ_n)] = E[G · ∇F(ξ₁, …, ξ_n)] for every n and every bounded C¹ function F with bounded gradient.
  - *Measures and functions.* A random signed measure Ĝ with almost surely finite total mass is Skorokhod integrable when its coordinate sequence G_n = ∫ e_n dĜ is; a random function g is read as the measure g μ.
  - Basis dependence is a theorem only for the solutions of §7.2 (QRV Theorem 2). The design either fixes the basis as a parameter or quantifies over all bounded bases (risk 5).
- **Checks.**
  1. Uniqueness: bounded smooth cylinder functions separate L¹(σ(ξ)), so S is unique.
  2. Mean zero (take F ≡ 1).
  3. A deterministic g ∈ L² ∩ L¹ has integral W(g), by Gaussian integration by parts.
  4. Agreement with the L² case. If u is in the domain of the divergence of WienerChaosAndMalliavinCalculus §5.1 (`divergence`) and ∫|u| dμ < ∞ almost surely, then its L¹ Skorokhod integral is δ(u). The reason is that the test functions are in 𝔻^{1,2} with DF = Σ ∂_iF e_i (WienerChaosAndMalliavinCalculus §§4.1–4.3).
  5. Agreement with §5.2 on adapted elementary integrands. For space-time noise, F bounded and measurable for the noise on [0, a] × D, and h ∈ L² supported in (a, b] × D, the integral of F h is F · W(h). Use a basis adapted to L²([0, a] × D) ⊕ L²((a, ∞) × D) and independence.
- **Needs.** §5.1; WienerChaosAndMalliavinCalculus §1.1, §§4.1–4.3 (cylinder functionals and the chain rule; Tau Ceti `TauCeti.cylinderGrad`), §5.1.

**T6.1 (§6.1) Heat kernels on the line and Robin heat kernels on an interval.**
- **On ℝ.** p_t(x, y) = g_t(x − y), the centred Gaussian density of variance t (Mathlib `gaussianPDFReal`). In Tau Ceti's convention it is `TauCeti.heatKernel (t/2)`, the kernel of ∂_t = ½∂_x². HeatEquationOnTheLineAndWidder's K_t is for ∂_t = ∂_x² (its Conventions).
- **On [0, L], with L > 0 and μ, ν ∈ ℝ.**
  - The Robin Laplacian is the self-adjoint operator −Δ_{μ,ν} of the closed, lower-bounded form q(f, g) = ∫₀^L f′g′ + μ f(0)g(0) − ν f(L)g(L) on H¹(0, L) (OperatorTheory/UnboundedOperators §4.7). Its domain is {f ∈ H² : f′(0) = μ f(0), f′(L) = ν f(L)}.
  - It has compact resolvent. With eigenpairs (λ_n, φ_n) forming an orthonormal basis, p_t(x, y) = Σ_n e^{−λ_n t/2} φ_n(x) φ_n(y) for t > 0. This is p(s, y; t, x) = p_{t−s}(x, y) in BCY's notation.
  - Diffusivity κ/2 is obtained by p^κ_t = p_{κt}.
  - BCY (101) characterises the kernel as the unique solution of the heat equation with these boundary conditions and δ initial data. That uniqueness is a theorem.
- **Conventions.** BCY Definition 4.1 takes μ = u − ½ and ν = −(v − ½) for the open KPZ equation with parameters u, v. CS18 Definition 2.5 takes Robin parameters (A, B) with f′(1) = −B f(1), so ν = −B.
- **Checks.**
  1. (filed) μ = ν = 0 gives the Neumann kernel Σ_{n∈ℤ} (g_t(x − y + 2nL) + g_t(x + y + 2nL)), and ∫₀^L p_t(x, y) dx = 1.
  2. (filed) Time homogeneity and symmetry: p_t(x, y) = p_t(y, x).
  3. (filed) Chapman–Kolmogorov: ∫₀^L p_r(x, z) p_{t−r}(z, y) dz = p_t(x, y).
  4. *Mass is not conserved when μ = ν = c ≠ 0.* φ(x) = e^{cx} satisfies φ′ = cφ at both ends and −φ″ = −c²φ. So ∫₀^L p_t(x, y) e^{cy} dy = e^{c²t/2} e^{cx}.
- **Needs.** OperatorTheory/UnboundedOperators §4.7; PDE Layer 1 (H¹(0, L), traces, Rellich compactness) and §6.3 (whole-line semigroup, agreement); SchrodingerOperatorsAndSpectralTypes (the Neumann Laplacian as the form operator on H¹, agreement for μ = ν = 0); Mathlib `gaussianPDFReal`; Tau Ceti `TauCeti.heatKernel`.

**T7.1 (§7.1) Itô–Walsh mild solutions of the multiplicative SHE** (BCY Definition 4.1, (100); CS18 Definition 2.5; ACQ (1.5), (1.11); AKQ (14)–(15); QRV (18)).
- **Definition.** Data:
  - D = ℝ, or D = [0, L] with Robin data (μ, ν);
  - diffusivity κ > 0, coupling β ∈ ℝ, initial time t₀;
  - space-time white noise ξ after t₀ (§5.1);
  - initial datum Z₀: a function or a Borel measure on D. On ℝ the measure must have Gaussian growth, ∫ e^{−c y²} |Z₀|(dy) < ∞ for every c > 0, as in HeatEquationOnTheLineAndWidder §1.1. Z₀ may be random, measurable at time t₀ and independent of the later noise (change 6).

  A mild solution is a random field Z on (t₀, ∞) × D, measurable for the predictable σ-algebra of the noise filtration started at t₀ (augmented by σ(Z₀)) times Borel(D), such that:
  - ∫_{t₀}^t ∫ p^κ_{t−s}(x, y)² E Z(s, y)² dy ds < ∞ for all (t, x);
  - Z(t, x) = ∫ p^κ_{t−t₀}(x, y) Z₀(dy) + β ∫_{t₀}^t ∫ p^κ_{t−s}(x, y) Z(s, y) ξ(ds, dy) almost surely, for every (t, x), with the kernel of §6.1.
- **Four-parameter field.** Z(x₀, t₀; x, t) for t₀ < t, all driven by one noise, such that for each (x₀, t₀) the slice is a mild solution from δ_{x₀} at t₀, adapted to the noise after t₀ (AKQ (14); QRV Theorem 6's z^{ν,β}). A jointly continuous version is a theorem (AKQ Theorem 3.1).
- **Checks.**
  1. (filed) β = 0 and Z₀ = δ_{x₀} on ℝ give Z = (2πκ(t − t₀))^{−1/2} exp(−(x − x₀)²/(2κ(t − t₀))).
  2. (filed) β = 0, μ = ν = 0 and Z₀ ≡ c on [0, L] give Z ≡ c (§6.1 Check 1).
  3. (filed) The sum of two solutions driven by the same noise is a solution with the summed data.
  4. Mean: for deterministic data, E Z(t, x) = ∫ p^κ_{t−t₀}(x, y) Z₀(dy) (§5.2 Check 3).
  5. On ℝ with κ = 1 and β = 0, Z is HeatEquationOnTheLineAndWidder's `gaussWeierstrass Z₀` evaluated at time (t − t₀)/2. This is the convention trap between ∂_t = ½∂_x² and ∂_t = ∂_x².
- **Needs.** §5.1, §5.2, §6.1; HeatEquationOnTheLineAndWidder §1.1.

**T7.2 (§7.2) Wick-ordered (Skorokhod) mild solutions** (QRV Definition 1 with (2)–(4); Definition 34 with (60)–(61); (18) for the parameters ν, β).
- **Definition.**
  - *Planar case.* Let ς be a finite measure on ℝ², ξ white noise on ℝ² not depending on time, and p the planar heat kernel of ½Δ, or of ½(ν∂_x² + ∂_y²) as in QRV (18). Then u ∈ L¹(ℝ² × (0, T] × Ω) is a solution if, for almost every (x, t), y ↦ ∫₀^t p(x − y, t − s) u(y, s) ds is Skorokhod integrable (§5.3), and u(x, t) = ∫ p(x − y, t) dς(y) + β × (that Skorokhod integral).
  - *One-dimensional space-time case.* The same with ξ space-time white noise on [0, ∞) × ℝ, viewed in ℝ² (QRV Definition 34).
- **Checks.**
  1. β = 0 gives the heat flow of ς.
  2. Mean: E u(x, t) = ∫ p(x − y, t) dς(y) (§5.3 Check 2).
  3. Solutions are linear in ς (QRV, after Definition 1).

  That the one-dimensional Wick-ordered solution is the Itô solution of §7.1 is QRV Theorem 4, left out. §5.3 Check 5 is its elementary core.
- **Needs.** §5.1, §5.3, §6.1.

**T8.1 (§8.1) Hopf–Cole solutions of the KPZ equation** (BCY §1.4 and Definition 4.1; ACQ (1.1)–(1.6); CS18 (2.5)–(2.6) and Remark 2.6; QRV (12)–(13)).
- **Definition.** Constants κ > 0, λ ≠ 0, σ ∈ ℝ; the canonical choice is κ = λ = σ = 1. A random field h on (t₀, ∞) × D is a Hopf–Cole solution of the formal equation ∂_t h = (κ/2) h_xx + (λ/2)(h_x)² + σξ when Z = exp(λh/κ) is a mild solution (§7.1) with diffusivity κ and coupling β = λσ/κ.
  - *Initial data.* exp(λh₀/κ) for a random or deterministic continuous h₀. *Narrow wedge*: Z₀ = δ₀, with h defined only for t > t₀.
  - *Open KPZ equation* on [0, L] with boundary parameters u, v (formally ∂_x h(0) = u, ∂_x h(L) = −v), in the canonical constants: Robin data μ = u − ½ and ν = ½ − v (BCY Definition 4.1). CS18 identifies the SHE's Robin parameters with the KPZ slopes without the ½ shift (Remark 2.6, formal). The design records both.
  - *Stationarity.* A law of h₀ ∈ C([0, L]) with h₀(0) = 0 is stationary for the open KPZ equation if the law of x ↦ h(t, x) − h(t, 0) does not depend on t, for the solution started from h₀ independent of the noise (BCY §1.4).
- **Checks.**
  1. (filed) Replacing Z by cZ, c > 0, adds (κ/λ) log c to h.
  2. (filed, restated) For σ = 0 and a positive classical solution of ∂_t Z = (κ/2) Z_xx, direct differentiation gives ∂_t h = (κ/2) h_xx + (λ/2) h_x². A smooth deterministic forcing ζ in place of ξ adds σζ, with no Itô correction.
  3. (filed) Zero noise on ℝ with δ₀ data: h = (κ/λ)[−½ log(2πκt) − x²/(2κt)].
  4. ACQ's convention is κ = 1, λ = −1, σ = 1: h = −log Z and ∂_t Z = ½ Z_xx − Zξ. Since −W is again a white noise, the laws agree with the canonical convention.
- **Needs.** §7.1; Mathlib `Real.log`, derivatives.

**T8.2 (§8.2) KPZ one-point laws** (QRV Theorem 5; ACQ (1.9)–(1.13)).
- **Definition.** Let z be the canonical narrow-wedge solution from (0, 0): ∂_t z = ½ z_xx + zξ, z(0, ·) = δ₀.
  - F_KPZ(t, a) = P(z(t, 0) ≤ a) (QRV Theorem 5).
  - With p(T, X) = (2πT)^{−1/2} e^{−X²/(2T)} and z = p·e^F, the crossover distribution is F_T(s) = P(F(T, X) + T/24 ≤ s) (ACQ (1.13)). Its independence of X is a theorem (AKQ Theorem 3.1(v)), so define it at X = 0 or as a function of (T, X).
  - The scaled form is s ↦ F_T(T^{1/3} s).
- **Checks.**
  1. (filed) E z(t, 0) = (2πt)^{−1/2} (§7.1 Check 4).
  2. Given z > 0 (part of the Hopf–Cole hypothesis), F_T(s) = F_KPZ(T, p(T, 0) e^{s − T/24}): the forms are monotone reparametrisations of each other.
- **Needs.** §7.1, §8.1.

**T8.3 (§8.3) The Hariya–Yor law** (BCY Definition 1.7, (8)–(10)).
- **Definition.** Let L > 0 and u, v ∈ ℝ. Let B₁, B₂ be independent standard Brownian motions on [0, L] from 0, with W the product of two copies of Tau Ceti `wienerMeasure` restricted to [0, L]. Set

  W(B₁, B₂) = (∫₀^L e^{−(B₁(s) − B₂(s))} ds)^{−(u+v)} e^{−v(B₁(L) − B₂(L))}.

  P^{u,v}_KPZ is the law with density W/E[W]. The Hariya–Yor law is the law of B₁ under it.
- **Checks.**
  1. E[W] < ∞ for all real u and v. For exponents m > 1 or m < 0 this is Jensen's inequality for x ↦ x^m; for 0 < m < 1 it follows from m = 1 (BCY (10) and the argument after it). For the e^{−v(·)} factor use Cauchy–Schwarz.
  2. (filed) u = v = 0: W ≡ 1, and the law is Brownian motion on [0, L].
  3. (filed) u + v = 0: W = e^{u(B₁(L) − B₂(L))}. By Cameron–Martin, B₁ is Brownian motion with drift u, independent of B₂ (StochasticCalculus Layer 8).
  4. The drift form BCY (9), with reference measure the drifts (−v, v), agrees with (8), by the same Cameron–Martin step.
- **Needs.** §8.1 (for the stationarity notion it is used with); StochasticCalculus §1.2 and Layer 8 (or §7.4); Tau Ceti `TauCeti.wienerMeasure`; Mathlib `Measure.withDensity`.

**T9.1 (§9.1) The continuum directed random polymer** (AKQ Definition 4.1, §5.1 point-to-point, §5.2 general length; QRV Theorems 4 and 6).
- **Definition.** Let β ≥ 0, (x, s) and (y, t) with s < t, and z = z^β the four-parameter field of §7.1 (κ = 1). The point-to-point polymer is a random probability measure P on C([s, t]) with paths from x to y. For s < t₁ < ⋯ < t_k < t its finite-dimensional density is ∏_{i=1}^{k+1} z(x_{i−1}, t_{i−1}; x_i, t_i) / z(x, s; y, t), with (t₀, x₀) = (s, x) and (t_{k+1}, x_{k+1}) = (t, y).
  - The point-to-line version uses z(x, s; t, ∗) = ∫ z(x, s; t, w) dw (AKQ Definition 4.1).
  - Consistency of these densities uses positivity and the Chapman–Kolmogorov identity of z (AKQ Theorem 3.1(iv), (vii)), which are theorems. So the definition is a predicate on a random measure, and its existence is left out.
- **Checks.**
  1. (filed) β = 0: z is the heat kernel and P is the Brownian bridge from (x, s) to (y, t) (Tau Ceti bridge carriers).
  2. (filed) E z(x, s; y, t) = p_{t−s}(y − x). The factors over disjoint time intervals are independent (§5.1 Check 3 with adaptedness), so the mean of z(x, s; y, t)·P is p_{t−s}(y − x) times the Brownian bridge law (AKQ Lemma 4.2).
- **Needs.** §7.1; StochasticCalculus §1.4 and §9.4 (Brownian bridges); Tau Ceti `TauCeti.brownianBridgeMeasure`.

**Carriers for `Suggested.lean`** (guidance; the design decides).
- Statable on the pins:
  - §1.1, §2.1, §3.1, §3.2, §4.3, §8.3 (all checks as statements);
  - §1.2, through `TauCeti.IsDeterminantal`, with S = Fin m × ℝ;
  - §2.2, through `condExpKernel`;
  - §4.1–§4.2, as predicates on laws with an existential coupling;
  - §5.1, through `TauCeti.IsIsonormal` on `Lp ℝ 2`.
- Statable only as predicates (the integral as an L²-limit property, not as sorry'd data): §5.2 and §5.3.
- The rest depend on those predicates: §6.1 needs the Robin form operator, which is not pinned, so its eigen-expansion would be a predicate on a given orthonormal basis; §7.1–§9.1 build on the integral predicates.

## Suppliers

All are on main, so supply runs from them to this roadmap only.

- **StochasticCalculus**:
  - §1.1 (continuous modifications);
  - §1.2 (Wiener space);
  - §1.3 (filtered Brownian motion);
  - §1.4 (bridge law, endpoint kernel);
  - §§3.1–3.2 (predictable measure, Brownian integral);
  - Layer 8 and §7.4 (Cameron–Martin, Girsanov);
  - §9.4 (bridges).
- **WienerChaosAndMalliavinCalculus**: §1.1 (isonormal processes), §§4.1–4.3 (cylinder functionals, chain rule), §5.1 (divergence, the L² case of §5.3 here); §7.2 (comparison only).
- **DeterminantalPointProcesses**: §2.1 (count-form definition), and its scope note on non-Hermitian kernels.
- **SpatialPointProcessFoundations**: §1.1 (`PointMeasure`).
- **SpecialFunctionsAiry**: §1.1 (Ai) and §8.5 (Airy kernel).
- **RandomMatrices**: §§8.3–8.4 (Airy-kernel process and F₂; agreement Check only).
- **OperatorTheory/UnboundedOperators**: §4.7 (closed forms).
- **PDE**: Layer 1 (H¹(0, L)) and §6.3 (whole-line heat semigroup).
- **SchrodingerOperatorsAndSpectralTypes**: the Neumann Laplacian as a form operator (agreement only).
- **HeatEquationOnTheLineAndWidder**: Conventions and §1.1 (`gaussWeierstrass`, measures of Gaussian growth).
- **Comparison only, not suppliers.** GeneralEllipticBoundaryProblems §5.2 (Robin problem, index); HamiltonJacobiAndConservationLaws §6.3 (deterministic Hopf–Cole for Burgers, in a Check); DysonBrownianMotion (its scope excludes the Airy line ensembles); LorentzianGeometry §6.1 (time separation, another reverse triangle inequality).
- **Tau Ceti** (pinned):
  - Airy, point processes and isonormal processes: `Real.airyAi`, `TauCeti.IsDeterminantal`, `TauCeti.PointMeasure`, `TauCeti.IsIsonormal`, `TauCeti.exists_isIsonormal`, `TauCeti.isonormalSigma`, `TauCeti.cylinderGrad`;
  - Brownian motion and bridges: `TauCeti.wienerMeasure`, `TauCeti.brownianBridge`, `TauCeti.brownianBridgeMeasure`, `TauCeti.brownianBridgeKernel`, `TauCeti.standardBrownianBridgeMeasure`;
  - heat kernel: `TauCeti.heatKernel`.
- **Mathlib**:
  - continuous maps: `ContinuousMap.measurableSpace`, `ContinuousMap.borel_eq_iSup_comap_eval`;
  - probability: `ProbabilityTheory.cond`, `ProbabilityTheory.condExpKernel`, `MeasureTheory.Filtration.predictable`, `ProbabilityTheory.IsBrownianReal`, `ProbabilityTheory.gaussianPDFReal`;
  - `EReal`, `Real.log`.

## Consumers

No roadmap on main, in an open pull request or in a board package consumes these definitions yet.
- DysonBrownianMotion names the Airy line ensembles as outside its scope.
- RandomMatrices stops at the one-time Airy point process.

The intended consumers are later roadmaps on the census results:
- geodesic networks and large deviations of the directed landscape;
- characterisations of the Airy line ensemble by the Brownian Gibbs property;
- edge limits of tilings;
- KPZ fluctuations of the planar SHE;
- stationary measures of the open KPZ equation and of strip polymers.

## Sources

Texts read through the sources service, all arXiv (licence class open-repository). Numbering is that of the arXiv version recorded in `sources.toml`; published venues are recorded with their DOIs.

- **DDV2024.** Das–Dauvergne–Virág, Duke 2026, arXiv v1. Definitions 3.1–3.2, (1.1)–(1.2), §10.1.
- **Dau2023.** Dauvergne, Invent. Math. 2025, arXiv v2. (1)–(2), (10), (13), Definitions 2.1 and 2.11, Lemma 2.8, the network definition on p. 3.
- **AH2023.** Aggarwal–Huang, Invent. Math. 2026, arXiv v2 (OCR text). §2.1: Definitions 2.1–2.4, Lemma 2.5 (printed pp. 27–29); Lemma 21.1 (p. 223). See risk 1.
- **QRV2022.** Quastel–Ramírez–Virág, Duke 2025, arXiv v3. Definitions 1, 8, 10, 11, 34; §2.1; Theorems 2–6; (12)–(14), (18).
- **BCY2023.** Barraquand–Corwin–Yang, Invent. Math. 2024, arXiv v2. §1.4, Definition 1.7, (8)–(10), Theorem 1.8, Definition 4.1, (100)–(101), Conjecture 4.2.
- **AH2021.** Aggarwal–Huang, Forum Math. Pi 2025, arXiv v3 (OCR text). Definitions 2.6–2.7.
- **DOV2022.** Dauvergne–Ortmann–Virág, *The directed landscape*, arXiv v7. (1), Definitions 1.2, 1.4, 8.1, 10.1, Remark 8.1, Theorem 1.3, Lemma 10.2, §12.
- **CH2014.** Corwin–Hammond, Invent. Math. 2014, arXiv v2. Definitions 2.1–2.3, Theorem 3.1.
- **PS2002.** Prähofer–Spohn, J. Stat. Phys. 2002, arXiv v3. (4.8)–(4.10).
- **ACQ2011.** Amir–Corwin–Quastel, CPAM 2011, arXiv v4. (1.1)–(1.13).
- **AKQ2014.** Alberts–Khanin–Quastel, J. Stat. Phys. 2014, arXiv v1. (14)–(15), Theorem 3.1, Definition 4.1, Lemma 4.2, §§5.1–5.2.
- **DQS2011.** Dalang–Quer-Sardanyons, Expo. Math. 2011, arXiv v1. Definition 2.1, (2.1), (2.5), Propositions 2.5–2.6.
- **CS2018.** Corwin–Shen, CPAM 2018, arXiv v2. Definition 2.5, Remark 2.6, Proposition 2.7.
- **DV2021.** Dauvergne–Virág, arXiv v4. §1.3, Example 1.6, (1.2), Definition 1.22.

Not fetched, because they are cited only as attribution in the texts above:
- Walsh's Saint-Flour notes (1986), presented by DQS;
- Hariya–Yor (2004) and Barraquand–Le Doussal, cited through BCY;
- Gerencsér–Hairer, for the ½ shift that BCY adopt;
- Mueller (1991), for positivity.

## Risks

1. **AH2023 (Aggarwal–Huang 2023) text.** The arXiv v2 PDF has 263 pages, mostly without a text layer, and its OCR extraction garbles displays.
   - §2.1 (Definitions 2.1–2.4, Lemma 2.5, printed pp. 27–29) was read on rendered pages of the fetched PDF. It is reflected in §1.2, §2.1 and §2.2.
   - Lemma 21.1 (printed p. 223) was read in the OCR text. It needs the monotone coupling Lemma 4.8, so the weakly-ordered variant of §2.1 is stated with existence as a hypothesis.
   - The design should read displays on rendered pages, not in the OCR text.
2. **Foundations of the SPDE strand.** §5.2 and §5.3 are this roadmap's own and are the heaviest part.
   - The Walsh integral needs StochasticCalculus §3.2's Brownian integral on a common filtration for countably many independent Brownian motions, and an L² series.
   - The predictable σ-algebra must be paired with Borel(D).
   - If the design finds the series route too long, the elementary-integrand isometric extension is the alternative. Either way the definition in `Suggested.lean` is a predicate, not sorry'd data.
3. **Robin heat kernel.**
   - The operator route needs H¹(0, L), the trace inequality for lower boundedness, and compact resolvent for the eigen-expansion. None of these is pinned on the interval with boundary values. OperatorTheory/UnboundedOperators §4.7 (closed forms) and PDE Layer 1 (W^{1,p} on domains, trace operator, Rellich compactness on bounded Lipschitz domains, per PDE's "Scope and ownership") are roadmap targets. In one dimension the trace inequality |f(x)|² ≤ ε‖f′‖² + C_ε‖f‖² is elementary.
   - The alternative is BCY (101) as a predicate ("p solves the boundary value problem with δ data"). It is cheaper, but Checks 2–4 then need the uniqueness theorem, which is not elementary.
   - The design chooses one and records the trade-off.
4. **Positivity of the avoidance probability** (§2.1) needs full support of Brownian bridges in the uniform topology. That is standard but not pinned. Without it the avoiding law is defined only under the hypothesis a > 0.
5. **Basis dependence in §5.3 and §7.2.** QRV fix an orthonormal basis of bounded functions. Independence of the basis is a theorem only for the solutions (QRV Theorem 2). A definition that fixes the basis is honest but clumsy; one that quantifies over all bounded bases is stronger than QRV's.
6. **Existence is everywhere a theorem.**
   - Airy line ensemble: CH14 Theorem 3.1.
   - Airy sheet: DOV Theorem 1.3.
   - Landscape: DOV §10.
   - SHE: CS18 Proposition 2.7; Walsh.
   - Four-parameter field: AKQ Theorem 3.1.
   - CDRP: AKQ.

   So every main definition is a predicate. Its Checks must not silently assume existence. In particular, §8.2 Check 2 uses positivity of z only as part of the Hopf–Cole hypothesis.
7. **Convention traps.** The design should state each as a Check or a table.
   - A, R, ℒ, 𝒮 and 𝒜 for the Airy ensembles (rate 2 against rate 1). AH2023's abstract calls 𝒮 = 2^{−1/2}R "parabolic", while DOV call R "parabolic".
   - Barrier names: CH14 has f upper and g lower; AH2023 has f lower and g upper.
   - ½∂_x² against ∂_x²: Tau Ceti `heatKernel` and HeatEquationOnTheLineAndWidder use ∂_t = ∂_x².
   - ACQ's λ = −1 sign.
   - The Robin conventions of CS18 (A, B with ∂Z(1) = −BZ(1), no ½ shift) against BCY (μ = u − ½, ν = ½ − v).
   - The extended kernel written with Ai(u − λ) in PS2002.
8. **Source slips found.**
   - BCY's display (SHE_{u,v}) writes the x = L condition as "∂_x h(t, x)|_{x=L} = νZ(t, 0)". The kernel condition (101) shows that ∂_x Z(t, L) = νZ(t, L) is meant.
   - DDV Definition 3.2 states independence for disjoint *closed* intervals, which is weaker than DOV's open-interval form.
   - AH2021's extraction is OCR and garbles the displays of Definition 2.6. The kernel above was checked against PS2002 (4.8) and against the s = t reduction.
9. **Scope growth.** §5.1–§5.3 and §7.2 are not in the filed list, but QRV's main theorems cannot be stated without them (changes 2–3). If the design must stay small, §7.2 and §5.3 could be split into a separate dictionary that cites §5.1. That split would leave QRV's main theorem unstated here.
