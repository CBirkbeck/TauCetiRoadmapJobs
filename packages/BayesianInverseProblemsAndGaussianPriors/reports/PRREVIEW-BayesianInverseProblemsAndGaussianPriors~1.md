# Review of BayesianInverseProblemsAndGaussianPriors (pull request #3261 at 965b583)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons of ownership rather than of truth: Mercer's theorem (2.2) is already a target of RandomMatrices §8.3 on main and is planned here a second time, and the route of the Feldman–Hájek theorem (1.2) rests on two results that nothing owns, while both cited sources state that theorem without proof. Every statement I could test (all 23 Lean statements and the README Checks) came out true, and all 29 locators into Stuart's survey are correct but one page. There are three small corrections and three format notes, none blocking. For the human reviewers: Sullivan's book and Lord–Powell–Shardlow could not be read, and the Lean was not compared with the author's earlier repository.

## R01 (P2) — Mercer's theorem in 2.2 is already a target of RandomMatrices §8.3 on main, and is restated here without citing it

Two roadmaps would each ask an implementer for the same theorem, with different hypotheses and no stated relation. RandomMatrices §8.3 (`TauCetiRoadmap/RandomMatrices/README.md`, lines 1003–1006) has the target: for a continuous positive semidefinite Hermitian kernel on a compact metric space with a finite Borel measure, the eigen-expansion converges uniformly on the support of the measure, the integral operator is trace class, and its trace is `∫ K(x,x) dμ`. The bullet "Mercer's theorem" of 2.2 here (lines 326–340, and `mercer` in `Suggested.lean`, line 290) is the real symmetric case of that statement with the measure of full support; this README never names RandomMatrices. The open roadmap DeterminantalPointProcesses already imports the theorem from RandomMatrices §8.3 by name.

The smallest change: in 2.2, in "Not owned here" and in the supplier contracts, cite RandomMatrices §8.3 as the owner of Mercer's theorem. Keep in 2.2 only what that section does not state and 2.2 consumes (continuous representatives `gᵢ` of the eigenfunctions with `νᵢ > 0`, and convergence along finite sets of indices), as a variant that says in one clause how it differs; then `mercer` in `Suggested.lean` is either dropped or its docstring says it is that variant. The remark on full support can stay as the comparison with §8.3's "uniformly on the support".

## R02 (P2) — The route of the Feldman–Hájek theorem in 1.2 uses Kakutani's dichotomy and Douglas's factorization, which no layer, supplier or pinned declaration provides, and the cited sources give no proof

An implementer of 1.2 has a three-line route for the dichotomy and none for the criterion, and both lean on results they would have to find and prove unannounced. The route (lines 193–196) invokes "Kakutani's dichotomy for the product of the laws of independent coordinates", and the statement of the criterion (lines 202–203) takes the operator `S` from "Douglas's factorization". Neither is a target of this roadmap or of a cited supplier section, and neither is in the pinned Mathlib or Tau Ceti (a search for both names finds only the Riesz–Markov–Kakutani files and authors' names; the only range-inclusion lemma for operators, `ker_le_ker_iff_range_le_range` in Mathlib's `Analysis/InnerProductSpace/Adjoint.lean`, line 221, is finite-dimensional). No other roadmap, on main or open, states either. The two locators given, [St, Theorem 6.13] and [Su, Theorem 2.51], are to statements: Stuart's has no proof, and his bibliography section sends the reader to Da Prato and Zabczyk for it (St lines 3749–3757 and 4529–4531).

The smallest change: add to 1.2 the two inputs as targets with their hypotheses (Kakutani's dichotomy for countable products of equivalent probability measures, in terms of the product of the Hellinger affinities of MathematicalStatisticsNonparametric §1.1; Douglas's lemma, range inclusion of bounded operators on a Hilbert space is equivalent to a factorization, with the uniqueness clause used here), and add a locator to a text that proves the criterion, for instance the one Stuart names.

## C01 — The truncation error of 2.1, for an initial segment of indices, is the equality case of MathematicalStatisticsNonparametric §8.3

For `S = {0, …, k − 1}` with `λ_{k−1} > 0`, the identity `E ‖u − m − ∑_{j ∈ S} γⱼ φⱼ‖² = ∑_{j ≥ k} λⱼ` is what §8.3's optimality of principal components states when it says that `span {φ₀, …, φ_{k−1}}` attains the bound `∑_{j ≥ k} λⱼ` (that README, lines 2454–2457). The bullet "Truncation error" (line 281) does not say so, and a reader cannot tell what is new. One clause would do: the statement extends §8.3's equality case to every finite set of indices and drops the positivity condition.

## C02 — The Lean statements of Layer 4 put no relation between the σ-algebra and the norm of `X`

The section variables of Layer 4 (`Suggested.lean`, line 410) are a normed group `X` with an arbitrary `MeasurableSpace X`; only `bayesPosterior_gaussian_wellPosed` adds `[BorelSpace X]`. For 4.1 the bound still goes through by monotonicity of `∫⁻`. For `sqHellinger_bayesPosterior_le` the README's own route needs a lower bound on `Z` uniform on the ball, obtained by integrating `exp(−Φ(u; 0) − r exp(ε‖u‖² + C))`, and a lower integral of a nonmeasurable positive function need not be positive. I checked the statement with the Borel σ-algebra, which is what the README means ("a normed space `X` of unknowns"). Adding `[BorelSpace X]` (or `[OpensMeasurableSpace X]`) to the two statements of 4.1 and 4.2 that integrate the norm would make the Lean say the same.

## C03 — Stuart's Theorem 2.5 is on p. 466, not p. 465

In "Beyond this roadmap" (line 746) the locator "[St, Theorems 2.4 and 2.5, pp. 464–465]" should read pp. 464–466: Theorem 2.4 is stated on p. 464 and continues on p. 465, and Theorem 2.5 opens p. 466 (St lines 622 and 673).

## N01 — The counterexample of 3.2 needs a finite value of `ρ` at `0`

In the bullet "Additive noise" (lines 397–399), `ρ(z) ∝ |z|^{-1/2} e^{-|z|}` is infinite at `0`, while the relation `exp(−Φ(u; y)) = c(y) ρ(y − G u)` with real `Φ` forces `ρ` finite everywhere. Write "for `z ≠ 0`, with any positive value at `0`", as the negative control of the same section does.

## N02 — The route of the linear Gaussian posterior in 5.3 uses continuity in `y` without naming its input

"Both sides are weakly continuous in `y`" (line 574) has no source; 4.2 with 4.3 gives it for the left side, and the *Needs:* line of 5.3 (line 591) lists neither.

## N03 — The Brownian Checks index the eigenvalues in three ways

1.1 and 1.3 use `j ≥ 1` with `(j − ½)`, 2.1 uses `j ≥ 0` with `(j + ½)` and the tail `∑_{j ≥ J}`, and the Check of 2.2 (line 354) writes `∑_{j > J}` for the same tail. One convention would make "twice the tail of 2.1" readable at sight.

## Questions for the author

- 2.2 says of Mercer's theorem that "the full-support hypothesis is not in the cited statements". Is that so for [LPS, Theorem 1.80], if it is stated for the closure of a bounded domain with Lebesgue measure, where full support is automatic? I could read neither Sullivan's book nor Lord–Powell–Shardlow.
- 4.2 says Sullivan's Hellinger distance has no factor `½` and his Proposition 5.12 has the constant `2`. I could not read the book; the comparison with Stuart's and Law–Stuart–Zygalakis's constant is correct as computed from their definitions (St line 4465, LSZ line 824).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `sqrt_hilbertSchmidt` | `C = diag(2, ½)`; Brownian covariance; `C = 0`; `C = I` on infinite-dim `H` | energy of `√C`: `5/2` = trace; of `C`: `17/4`; Brownian `∑ = 0.5000`; `0 = 0`; `I` not summable | true | none |
| 1.2 dichotomy and criterion | `C₁ = diag(1,0)`, `C₂ = diag(4,0)`; `diag(1,0)` vs `diag(0,1)`; two Diracs; ratios `1 + i^{-1/2}` | `S = diag(2,0)`, `SS* − P = diag(3,0)`: equivalent; ranges differ: singular; `P = S = 0`, needs `m₁ = m₂`; `∑ i⁻¹ = ∞`: singular | true; matches St Theorem 6.13 | R02 (route) |
| 1.3 shifts | Brownian, `h = t` and `h = 1`; Dirac | `⟪h,bⱼ⟫²/aⱼ = 2/((j−½)π)²` summable; `= 2` for every `j`; Dirac: only `h = 0` | true | none |
| 1.3 diagonal | Stuart Example 6.17; finite dimension | `a₂/a₁ − 1 = (kπ)⁻²`, `∑ (kπ)⁻⁴ = 0.0111111 = 1/90`; finite sums always finite | true | none |
| 1.3 dilations | `c = 0, 2, −1` | point mass, singular; `(c² − 1)² = 9` per term; `−1` preserves a centred law | true | none |
| 2.1 truncation | Brownian `J = 5, 20, 80`; `u = (Z, 0)` with `φ₁ = 5e₁` | tails `0.02020, 0.005065, 0.00127`; unrestricted sum gives `625`, restricted gives `0 = ∑_{j∉S} λⱼ` | true | C01 |
| 2.1 Gaussian coefficients | `u = (Z, Z² − 1)`; no positive eigenvalue | `Var = (1, 2)`, covariance `0`, dependent: hypothesis needed; empty index family is independent | true | none |
| 2.2 covariance as integral operator | junk values of `c` where `U(·, x) ∉ L²(P)` | null set of `x`; `|c(x,y)|² ≤ v(x)v(y)`, `∫∫ = (E‖u − m‖²)²` | true | none |
| 2.2 Mercer | `[0,1] ∪ {2}` with Lebesgue measure; empty `K`; `νᵢ = 0` terms | operator `0`, series `0`, `c(2,2) = 1`: full support needed; empty basis; zero terms ignore `gᵢ` | true | R01 |
| 2.2 uniform convergence | Brownian at `x = 1` | sup error `0.04040, 0.01013, 0.00253` = twice the tails of 2.1 | true | N03 |
| 3.1 definitions | `μ₀ = δ₀`, `Φ = y²`; `Z = ∞` | `Z = e^{−y²}`, posterior `δ₀`; `∞⁻¹ = 0` gives the zero measure | as stated | none |
| 3.2 additive noise | `N(0,1)` prior and noise; `ρ = |z|⁻²`; `|z|^{-1/2}e^{-|z|}` with `|u|^{-1/2}` prior | `Z = e^{−y²/4}/√2 = 0.7071, 0.5507, 0.001365`; `Z = ∞` on `(0,1)`; `Z(0) ∝ ∫|u|⁻¹ = ∞` | true | N01 |
| 3.2 Gaussian noise | `Φ ≥ 0`; `κ` empty | `Z ≤ μ₀(X) = 1`; `Z = 1` | true | none |
| 4.1 normalizability | `Φ = −u²/4`, `Φ = −u²` under `N(0,1)` | `Z = √2`; `Z = ∞` | true | C02 |
| 4.2 expectations | `N(0,1)` vs `N(a,1)`, `f = id`, `a = 0.01, 0.3, 1, 3` | ratios `0.99998, 0.981, 0.842, 0.550`; Stuart's `2·d_Hell = √(2·sqHellinger)` | true | none |
| 4.2 data dependence | posteriors `N(y/2, ½)`; jump potential; `(iv) ⇒` lower bound on `Z` | `2(1 − e^{−Δ²/16}) = 0.00125, 0.12117, 1.26424 ≤ Δ²/8`; `N(0,1) → N(0,½)`; `Φ(u;y) ≤ Φ(u;0) + r e^{ε‖u‖²+C}` | true | C02 |
| 4.3 Gaussian potential | `G = id`; `G = e^{u²}` | `M(0.01) = 1.4560`, `ln 3 > 0.09`; (iv) fails for `ε < 1` | true | none |
| 5.1 minimizers | `Φ = −x²`; `ℓ²` with `J = id` | `I = −h²/2` unbounded; `I(eₙ) = n⁻²`, infimum `0` not attained | true | none |
| 5.2 modes | `N(0,1)`, `Φ = (y − u)²/2`; zero measure; negative `f` | minimum at `y/2`; every point a mode of `0`; `argmax f = argmax max(f,0)` | definition determines its object | none |
| 5.3 linear Gaussian | scalar; `C = 0`; `Γ` singular | `K = ½`, `P⁺ = ½`; `K = 0`, posterior `δ_{m₀}`; junk inverse `0` gives the prior | true | N02 |
| 5.3 MAP and Tikhonov | push-through with `C = cI`, `Γ = γI`; `ι` empty | `cAᵀ(cAAᵀ + γ)⁻¹ = (AᵀA + (γ/c))⁻¹Aᵀ`; `α = 1` in the Hilbert form; `u = 0 = K y` | true | none |

- Source locators checked against the text: 29 of 29 into St (one page wrong, C03); 2 into LSZ by number (arXiv v1; the printed pages of the Springer edition were not checked).
- Library declarations opened at the pins: 14 (Mathlib `covarianceOperator` and `covarianceOperator_of_not_memLp`, `IsGaussian.exists_integrable_exp_sq`, `multivariateGaussian`, `HasGaussianLaw.iIndepFun_of_covariance_eq_zero`, `posterior_eq_withDensity`, `condDistrib_ae_eq_of_measure_eq_compProd`; Tau Ceti `nuclearENorm`, `nuclearENorm_ne_top_iff_summable`, `singularValue`, `hilbertSchmidtEnergy`, the real functional-calculus instance, `exists_hilbertBasis_forall_hasEigenvector`, `multivariateGaussian_eq_withDensity`).
- Cross-roadmap citations resolved: MathematicalStatisticsNonparametric §1.1 and §§8.1–8.4, KalmanFiltering §1.1, §1.5, §2.2 and §3.1, StochasticCalculus §8.1 (all on main), RegularizationOfLinearIllPosedProblems §4.1 (open, a new roadmap); the eight copied definitions agree with their owners' `Suggested.lean`.
- Dependency check: `depcheck: 45 roadmaps, 387 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates with 23 `sorry` warnings and nothing else. The elaborated types of all 38 declarations were compared with the README; the five dropped section binders are unused instances on definitions (C02 is about a binder that was never there).
- One-tactic probe (`rfl`, `simp`, `infer_instance`) on a copy of the file: none of the 23 statements closes. No sorried data, no `set_option`.
- Duplication search by object over main and the open roadmaps: Mercer (R01); Feldman–Hájek, Bayes posterior, MAP, Hellinger expectation bound: no other owner. The scalar and isotropic Gaussian updates of MathematicalStatisticsFoundations §9.4 and DenoisingDiffusion §1.2 are special cases in another form, not the matrix statement of 5.3.
- Pull-request text: counts (23 statements, 15 definitions, 8 copies), suppliers and pins (Mathlib 1b1ccf4, Tau Ceti 2fd255d) agree with the head.

Overlap check: read RegularizationOfLinearIllPosedProblems, MonteCarloMultilevelAndSDESchemes, ConjugatePriorsAndPosteriorUpdates, GaussianChannelsAndWaterFilling, KalmanFiltering, MathematicalStatisticsNonparametric, MathematicalStatisticsSemiparametric (the third list is empty); the Tikhonov operator: RegularizationOfLinearIllPosedProblems; the Kalman gain and update: KalmanFiltering; covariance, eigen-expansions, Hellinger distance: MathematicalStatisticsNonparametric; Mercer's theorem, found outside the lists: RandomMatrices (R01).

Source independence: 14 passages compared with 2 sources (St, LSZ), none shared; largest share St, 29 of 57 locators; contents compared with St (sections 2 to 6): independent, since Layer 1 draws on §6, Layer 3 on §2 and §6, Layer 4 on §4, Layer 5 on §5 and §2, and Layer 2 on other sources. Su (19 locators) and LPS (7) could not be read.

Research link: Layers 3–5 are the well-posedness and MAP theory of Stuart (2010), Theorems 4.1, 4.2 and 5.4; Layer 1 is the Feldman–Hájek theory that function-space sampling and data assimilation (Law, Stuart and Zygalakis, 2015) rest on. Rests on St, read, and on the README's "Downstream consumers".

## Not verifiable

- [Su] Sullivan, *Introduction to Uncertainty Quantification*: paywalled; none of its 19 locators was checked.
- [LPS] Lord, Powell and Shardlow: no legal copy found (the publisher's page only); none of its 7 locators was checked.
- [LSZ] printed pages 17 and 65 of the Springer edition: only the arXiv version was read, where Lemma 1.30 and §3.3 have the same numbers and are on pp. 19 and 64.

## Source issues

- none

## For the human reviewers

- **Not tested.** Su (19 of 57 locators) and LPS (7) could not be read: their wording and contents were not compared with Layers 1, 2 and 4. St, with the largest share, was read in full at its locators.
- **Licence.** The README's "Prior formalization" names the author's own repository lean-NASC (stated there as Apache-2.0) as stating targets of all five layers; `Suggested.lean` was not compared with it.
